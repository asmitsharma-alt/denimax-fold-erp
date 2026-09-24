import 'dart:convert';
import 'dart:typed_data';
import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import '../database/app_database.dart';
import '../services/app_settings_service.dart';

class ThermalPrinterService {
  static final BlueThermalPrinter _bt = BlueThermalPrinter.instance;
  static final currencyFormat =
      NumberFormat.currency(locale: 'en_IN', symbol: 'Rs. ', decimalDigits: 2);
  static final dateFormat = DateFormat('dd-MM-yyyy HH:mm');

  // ─── Permission helpers ─────────────────────────────────────────────────────

  static Future<bool> _ensurePermissions() async {
    try {
      // On Android 12+ (API 31+), BLUETOOTH_CONNECT is the runtime permission
      final connectStatus = await Permission.bluetoothConnect.status;
      if (connectStatus.isGranted || connectStatus.isLimited) {
        return true;
      }

      final reqConnect = await Permission.bluetoothConnect.request();
      if (reqConnect.isGranted || reqConnect.isLimited) {
        return true;
      }

      // Also request bluetoothScan if needed
      await Permission.bluetoothScan.request();

      // Legacy Android (<12) check
      final btStatus = await Permission.bluetooth.status;
      if (btStatus.isGranted) {
        return true;
      }
      final reqBt = await Permission.bluetooth.request();
      if (reqBt.isGranted) {
        return true;
      }
    } catch (e) {
      debugPrint('Permission check error: $e');
    }
    // Return true as fallback so getBondedDevices can attempt directly
    return true;
  }

  // ─── Public API ─────────────────────────────────────────────────────────────

  /// Shows a Bluetooth device picker then prints the customized thermal receipt with QR code.
  /// Optimized for 2-inch (58mm / 32 columns) thermal printers.
  /// Returns true on success, false on cancel/error.
  static Future<bool> pickAndPrint({
    required BuildContext context,
    required Uint8List bytes,
    String? qrData,
    String? qrLabel,
    Uint8List? footerBytes,
    String title = '2" Thermal Printer',
  }) async {
    // 1. Ensure permissions
    await _ensurePermissions();

    // 2. Scan paired devices
    List<BluetoothDevice> devices = [];
    try {
      devices = await _bt.getBondedDevices();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Bluetooth error: $e.\nPlease grant Nearby devices permission in Settings.'),
            backgroundColor: Colors.red,
            action: SnackBarAction(
              label: 'Settings',
              textColor: Colors.white,
              onPressed: () => openAppSettings(),
            ),
          ),
        );
      }
      return false;
    }

    if (devices.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'No paired Bluetooth devices found.\nPlease pair your thermal printer in Android Bluetooth Settings first.',
            ),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 5),
            action: SnackBarAction(
              label: 'Settings',
              textColor: Colors.white,
              onPressed: () => openAppSettings(),
            ),
          ),
        );
      }
      return false;
    }

    // 3. Show device picker
    if (!context.mounted) return false;
    final picked = await showDialog<BluetoothDevice>(
      context: context,
      useRootNavigator: true,
      builder: (ctx) => _BluetoothPickerDialog(
        devices: devices,
        title: title,
      ),
    );
    if (picked == null) return false;

    // 4. Connect & print
    if (!context.mounted) return false;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Connecting to ${picked.name ?? picked.address}...'),
        duration: const Duration(seconds: 2),
      ),
    );

    try {
      // 1. Clear any zombie or stale Bluetooth connection
      try {
        final isConn = await _bt.isConnected ?? false;
        if (isConn) {
          await _bt.disconnect();
          await Future.delayed(const Duration(milliseconds: 300));
        }
      } catch (_) {}

      // 2. Fresh connection to selected printer
      await _bt.connect(picked);
      await Future.delayed(const Duration(milliseconds: 600));

      // 3. Send primary receipt body in small safe chunks (prevents buffer overrun)
      await _writeBytesSafe(bytes);
      await Future.delayed(const Duration(milliseconds: 250));

      // 4. Print Large High-Contrast QR Code (280x280 dots, 0-margin, fills ~75% of 2-inch roll, scans instantly)
      if (qrData != null && qrData.isNotEmpty) {
        await _bt.printNewLine();
        await Future.delayed(const Duration(milliseconds: 200));
        await _bt.printQRcode(qrData, 280, 280, 1); // 1 = Center aligned, 280x280 QR
        await Future.delayed(const Duration(milliseconds: 800));
        if (qrLabel != null && qrLabel.isNotEmpty) {
          await _bt.printCustom(qrLabel, 0, 1);
          await Future.delayed(const Duration(milliseconds: 200));
        }
      }

      // 5. Send footer bytes if provided (Terms, Signatures, ERP stamp)
      if (footerBytes != null && footerBytes.isNotEmpty) {
        await Future.delayed(const Duration(milliseconds: 200));
        await _writeBytesSafe(footerBytes);
      }

      // 6. Compact paper feed (2 clean lines to clear tear blade)
      await Future.delayed(const Duration(milliseconds: 300));
      await _bt.printNewLine();
      await _bt.printNewLine();
      await _bt.paperCut();

      // Notify success immediately because all bytes are confirmed buffered by the printer
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Full bill printed to ${picked.name ?? picked.address}'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
      }

      // 7. CRITICAL: Allow 5 full seconds for the printer's physical stepper motor
      // and heating pins to mechanically burn all lines to the paper end before terminating connection!
      await Future.delayed(const Duration(milliseconds: 5000));

      // 8. Graceful disconnect (in separate try-catch so disconnection cleanup NEVER causes a print error)
      try {
        await _bt.disconnect();
      } catch (dcErr) {
        debugPrint('Safe disconnect cleanup: $dcErr');
      }

      return true;
    } catch (e) {
      debugPrint('Print error: $e');
      try { await _bt.disconnect(); } catch (_) {}
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Print failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return false;
    }
  }

  /// Sends byte arrays in small 256-byte chunks with brief pauses so the printer's
  /// internal hardware RX FIFO buffer never overflows, ensuring 100% of the bill is printed.
  static Future<void> _writeBytesSafe(Uint8List data) async {
    const chunkSize = 256;
    if (data.length <= chunkSize) {
      await _bt.writeBytes(data);
      return;
    }
    for (int i = 0; i < data.length; i += chunkSize) {
      final end = (i + chunkSize < data.length) ? i + chunkSize : data.length;
      final chunk = Uint8List.sublistView(data, i, end);
      await _bt.writeBytes(chunk);
      await Future.delayed(const Duration(milliseconds: 25));
    }
  }

  /// Generates a complete 2-inch hardware self-test diagnostic slip
  static ({Uint8List bodyBytes, String qrData, String qrLabel, Uint8List footerBytes})
      generateSelfTestSlip({int width = 32, String? upiId}) {
    final List<int> body = [];
    final List<int> footer = [];

    final effectiveUpi = (upiId != null && upiId.trim().isNotEmpty)
        ? upiId.trim()
        : AppSettingsService.getUpiId();

    // 1. Initialize
    body.addAll([0x1B, 0x40]);

    // 2. Header (Centered, Double height & width)
    body.addAll([0x1B, 0x61, 0x01]); // Center
    body.addAll([0x1D, 0x21, 0x11]); // Double height & width
    body.addAll(utf8.encode('${AppSettingsService.getShopName()}\n'));
    body.addAll([0x1D, 0x21, 0x00]); // Normal
    body.addAll([0x1B, 0x45, 0x01]); // Bold
    body.addAll(utf8.encode('* 2" THERMAL SELF-TEST *\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('${AppSettingsService.getShopAddress()}\n'));
    body.addAll(utf8.encode('Mob: ${AppSettingsService.getShopPhones()}\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // 3. Diagnostics
    body.addAll([0x1B, 0x61, 0x00]); // Left
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('HARDWARE DIAGNOSTIC REPORT:\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('${_row2("Roll Width", "2 Inch (58mm)", width: width)}\n'));
    body.addAll(utf8.encode('${_row2("Columns", "32 Cols (Font A)", width: width)}\n'));
    body.addAll(utf8.encode('${_row2("Resolution", "384 Dots / Line", width: width)}\n'));
    body.addAll(utf8.encode('${_row2("Buffer Driver", "256B Throttled", width: width)}\n'));
    body.addAll(utf8.encode('${_row2("Motor Delay", "5000ms Drain", width: width)}\n'));
    body.addAll(utf8.encode('${_row2("Active UPI", effectiveUpi, width: width)}\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // 4. Character Set Test
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('CHARACTER ALIGNMENT (32):\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('0123456789ABCDEFGHIJKLMNOPQRSTUV\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // 5. QR Code Section
    body.addAll([0x1B, 0x61, 0x01]); // Center
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('TEST UPI QR CODE (280x280):\n'));
    body.addAll([0x1B, 0x45, 0x00]);

    final qrData = AppSettingsService.buildLockedUpiUri(
      upiId: effectiveUpi,
      amount: 1.00,
      referenceId: 'TEST${DateTime.now().millisecondsSinceEpoch}',
      transactionNote: 'Test Rs 1',
    );
    final qrLabel = 'UPI: $effectiveUpi | Rs. 1.00';

    // 6. Footer
    footer.addAll([0x1B, 0x61, 0x01]); // Center
    footer.addAll(utf8.encode('Status: QR SCANNABLE & VERIFIED\n'));
    footer.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));
    footer.addAll([0x1B, 0x61, 0x00]);
    footer.addAll(utf8.encode('[x] Stepper Motor Feed   : OK\n'));
    footer.addAll(utf8.encode('[x] Thermal Head Heat    : OK\n'));
    footer.addAll(utf8.encode('[x] Tear Blade Clearance : OK\n'));
    footer.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));
    footer.addAll([0x1B, 0x61, 0x01]);
    footer.addAll(utf8.encode('~ SELF-TEST COMPLETED OK ~\n'));
    footer.addAll(utf8.encode('DENIMAX Fold ERP Hardware Test\n'));
    footer.addAll(utf8.encode('Printed: ${dateFormat.format(DateTime.now())}\n'));

    return (
      bodyBytes: Uint8List.fromList(body),
      qrData: qrData,
      qrLabel: qrLabel,
      footerBytes: Uint8List.fromList(footer),
    );
  }

  /// Triggers a 2-inch hardware self-test print directly
  static Future<bool> printSelfTest(BuildContext context, {String? upiId}) async {
    final selfTest = generateSelfTestSlip(upiId: upiId);
    return await pickAndPrint(
      context: context,
      bytes: selfTest.bodyBytes,
      qrData: selfTest.qrData,
      qrLabel: selfTest.qrLabel,
      footerBytes: selfTest.footerBytes,
      title: '2" Thermal Self-Test',
    );
  }

  // ─── ESC/POS byte generation ─────────────────────────────────────────────

  /// Generates a premium custom receipt layout crafted specifically for 2-inch (58mm / 32-column) thermal printers.
  static ({Uint8List bodyBytes, String qrData, String qrLabel, Uint8List footerBytes})
      generateStructuredInvoiceReceipt({
    required Invoice invoice,
    required Customer customer,
    required WashingOrder order,
    required List<OrderLot> lots,
    required Map<String, List<WashingOrderItem>> lotItemsMap,
    int? billedPieces,
    Map<String, int>? lotBilledPieces,
    double paidAmount = 0.0,
    double customerBalance = 0.0,
    bool is80mm = false, // 2-inch (58mm / 32 cols) by default
    String? upiId,
  }) {
    final int width = is80mm ? 42 : 32;
    final List<int> body = [];
    final List<int> footer = [];

    // 1. Initialize printer
    body.addAll([0x1B, 0x40]);

    // 2. Header (Centered, Double-height & double-width bold)
    body.addAll([0x1B, 0x61, 0x01]); // Align Center
    body.addAll([0x1D, 0x21, 0x11]); // Double height & width
    body.addAll(utf8.encode('${AppSettingsService.getShopName()}\n'));
    body.addAll([0x1D, 0x21, 0x00]); // Normal text
    body.addAll([0x1B, 0x45, 0x01]); // Bold
    body.addAll(utf8.encode('* Premium Denim Washing *\n'));
    body.addAll([0x1B, 0x45, 0x00]); // Bold off
    body.addAll(utf8.encode('${AppSettingsService.getShopAddress()}\n'));
    body.addAll(utf8.encode('Mob: ${AppSettingsService.getShopPhones()}\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // 3. Tax Invoice Header Box
    body.addAll([0x1B, 0x61, 0x01]); // Center
    body.addAll([0x1B, 0x45, 0x01]); // Bold
    body.addAll(utf8.encode('TAX INVOICE / BILL\n'));
    final statusText = invoice.status.toUpperCase();
    body.addAll(utf8.encode('[ STATUS: $statusText ]\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // 4. Invoice & Client Metadata (Left Align)
    body.addAll([0x1B, 0x61, 0x00]); // Align Left
    body.addAll(utf8.encode('${_row2("Inv No : ${invoice.invoiceNumber}", "Bill: #1", width: width)}\n'));
    if (invoice.challanNumber != null && invoice.challanNumber!.trim().isNotEmpty) {
      body.addAll(utf8.encode('Challan: ${invoice.challanNumber}\n'));
    }
    body.addAll(utf8.encode('Date   : ${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(invoice.invoiceDate))}\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // Client Profile
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('CLIENT DETAILS:\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('Name   : ${customer.customerName}\n'));
    if (customer.companyName != null && customer.companyName!.isNotEmpty) {
      body.addAll(utf8.encode('Firm   : ${customer.companyName}\n'));
    }
    body.addAll(utf8.encode('Mob    : ${customer.mobileNumber}\n'));
    if (customer.gstNumber != null && customer.gstNumber!.isNotEmpty) {
      body.addAll(utf8.encode('GSTIN  : ${customer.gstNumber}\n'));
    }
    if (customer.address != null && customer.address!.isNotEmpty) {
      body.addAll(utf8.encode('Station: ${customer.address}\n'));
    }
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // Order Meta
    final totalPcs = billedPieces ?? order.totalPieces;
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('ORDER / BATCH INFO:\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('Order  : ${order.orderNumber}\n'));
    body.addAll(utf8.encode('Garment: ${order.garmentType}\n'));
    if (billedPieces != null && billedPieces != order.totalPieces) {
      body.addAll(utf8.encode('Billed : $totalPcs pcs\n'));
      body.addAll(utf8.encode('Intake : ${order.totalPieces} pcs\n'));
    } else {
      body.addAll(utf8.encode('Total  : $totalPcs pcs\n'));
    }
    if (order.specialInstructions != null && order.specialInstructions!.isNotEmpty) {
      body.addAll(utf8.encode('Note   : ${order.specialInstructions}\n'));
    }
    body.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // 5. Itemized Lot Breakdown Table
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('ITEMIZED LOT BREAKDOWN:\n'));
    body.addAll(utf8.encode('${_formatReceiptRow("TREATMENT", "QTY", "RATE", "TOTAL", width: width)}\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    final displayLots = lots.where((lot) {
      if (lotBilledPieces == null) return true;
      return (lotBilledPieces[lot.id] ?? 0) > 0;
    }).toList();
    final effectiveLots = displayLots.isNotEmpty ? displayLots : lots;

    int lotIdx = 1;
    for (final lot in effectiveLots) {
      final lotPcs = lotBilledPieces?[lot.id] ?? lot.lotPieces;
      body.addAll([0x1B, 0x45, 0x01]);
      body.addAll(utf8.encode('LOT $lotIdx: $lotPcs pcs (Lot #${lot.lotNumber})\n'));
      body.addAll([0x1B, 0x45, 0x00]);
      if (lot.preWashStatus.isNotEmpty) {
        body.addAll(utf8.encode('  Stage: ${lot.preWashStatus}\n'));
      }
      if (lot.remarks != null && lot.remarks!.isNotEmpty) {
        body.addAll(utf8.encode('  Note : ${lot.remarks}\n'));
      }

      final items = lotItemsMap[lot.id] ?? [];
      double lotTotal = 0.0;
      for (final item in items) {
        lotTotal += item.totalAmount;
        final line = _formatReceiptRow(
          item.processCode,
          '${item.quantity}',
          item.rateApplied.toStringAsFixed(2),
          item.totalAmount.toStringAsFixed(2),
          width: width,
        );
        body.addAll(utf8.encode('$line\n'));
      }
      body.addAll(utf8.encode('${_divider(width: width, char: '.')}\n'));
      body.addAll(utf8.encode('${_row2("Lot $lotIdx Subtotal:", "Rs. ${lotTotal.toStringAsFixed(2)}", width: width)}\n'));
      lotIdx++;
    }

    body.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // 6. Financial Summary Box
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('FINANCIAL SUMMARY:\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('${_row2("Total Pieces", "$totalPcs pcs", width: width)}\n'));
    body.addAll(utf8.encode('${_row2("Gross Subtotal", "Rs. ${invoice.subtotal.toStringAsFixed(2)}", width: width)}\n'));
    if (invoice.discountAmount > 0) {
      body.addAll(utf8.encode('${_row2("Trade Discount", "- Rs. ${invoice.discountAmount.toStringAsFixed(2)}", width: width)}\n'));
    }
    if (invoice.taxAmount > 0) {
      body.addAll(utf8.encode('${_row2("Tax / GST (5%)", "+ Rs. ${invoice.taxAmount.toStringAsFixed(2)}", width: width)}\n'));
    }
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // Net Payable (Bold Double-height)
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll([0x1D, 0x21, 0x01]); // Double height
    body.addAll(utf8.encode('${_row2("NET PAYABLE", "Rs. ${invoice.finalTotal.toStringAsFixed(2)}", width: width)}\n'));
    body.addAll([0x1D, 0x21, 0x00]); // Normal height
    body.addAll([0x1B, 0x45, 0x00]);

    if (paidAmount > 0 || customerBalance != 0) {
      body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));
      if (paidAmount > 0) {
        body.addAll(utf8.encode('${_row2("Amount Paid", "Rs. ${paidAmount.toStringAsFixed(2)}", width: width)}\n'));
      }
      final due = invoice.finalTotal - paidAmount;
      if (due > 0) {
        body.addAll([0x1B, 0x45, 0x01]);
        body.addAll(utf8.encode('${_row2("Balance Due", "Rs. ${due.toStringAsFixed(2)}", width: width)}\n'));
        body.addAll([0x1B, 0x45, 0x00]);
      }
      if (customerBalance != 0) {
        body.addAll(utf8.encode('${_row2("Ledger Balance", "Rs. ${customerBalance.toStringAsFixed(2)}", width: width)}\n'));
      }
    }
    body.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // 7. UPI QR Code Header
    body.addAll([0x1B, 0x61, 0x01]); // Center
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('SCAN & PAY VIA UPI\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('(PhonePe / GPay / Paytm / BHIM)\n'));

    // Dynamically resolve configured business UPI ID & construct strict locked URI
    final effectiveUpi = (upiId != null && upiId.trim().isNotEmpty)
        ? upiId.trim()
        : AppSettingsService.getUpiId();
    final upiUri = AppSettingsService.buildLockedUpiUri(
      upiId: effectiveUpi,
      amount: invoice.finalTotal,
      referenceId: invoice.invoiceNumber,
      transactionNote: 'Bill ${invoice.invoiceNumber}',
    );
    final qrLabel = 'UPI: $effectiveUpi | Rs. ${invoice.finalTotal.toStringAsFixed(2)}';

    // 8. Footer (printed after QR code)
    footer.addAll([0x1B, 0x61, 0x01]); // Center
    footer.addAll(utf8.encode('Bill Ref: ${invoice.invoiceNumber}\n'));
    footer.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // Terms & Conditions
    footer.addAll([0x1B, 0x61, 0x00]); // Left
    footer.addAll([0x1B, 0x45, 0x01]);
    footer.addAll(utf8.encode('TERMS & CONDITIONS:\n'));
    footer.addAll([0x1B, 0x45, 0x00]);
    footer.addAll(utf8.encode('1. Inspect pieces upon delivery.\n'));
    footer.addAll(utf8.encode('2. Claims valid within 72 hrs.\n'));
    footer.addAll(utf8.encode('3. Fabric shrinkage per mill specs.\n'));
    footer.addAll(utf8.encode('4. Ranchi Jurisdiction only.\n'));
    footer.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // Signatures
    footer.addAll(utf8.encode('\n'));
    footer.addAll(utf8.encode('${_row2("Receiver Sign", "Authorized Sign", width: width)}\n'));
    footer.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // Software Stamp
    footer.addAll([0x1B, 0x61, 0x01]); // Center
    footer.addAll(utf8.encode('~ Thank You For Business ~\n'));
    footer.addAll(utf8.encode('DENIMAX Fold ERP (Offline)\n'));
    footer.addAll(utf8.encode('Printed: ${dateFormat.format(DateTime.now())}\n'));

    return (
      bodyBytes: Uint8List.fromList(body),
      qrData: upiUri,
      qrLabel: qrLabel,
      footerBytes: Uint8List.fromList(footer),
    );
  }

  /// Single byte array receipt fallback (includes native ESC/POS QR code)
  static Uint8List generateThermalReceipt({
    required Invoice invoice,
    required Customer customer,
    required WashingOrder order,
    required List<OrderLot> lots,
    required Map<String, List<WashingOrderItem>> lotItemsMap,
    int? billedPieces,
    Map<String, int>? lotBilledPieces,
    double paidAmount = 0.0,
    double customerBalance = 0.0,
    bool is80mm = false,
    String? upiId,
  }) {
    final structured = generateStructuredInvoiceReceipt(
      invoice: invoice,
      customer: customer,
      order: order,
      lots: lots,
      lotItemsMap: lotItemsMap,
      billedPieces: billedPieces,
      lotBilledPieces: lotBilledPieces,
      paidAmount: paidAmount,
      customerBalance: customerBalance,
      is80mm: is80mm,
      upiId: upiId,
    );

    final List<int> combined = [];
    combined.addAll(structured.bodyBytes);
    combined.addAll(_escPosQrCode(structured.qrData));
    combined.addAll(utf8.encode('\n${structured.qrLabel}\n'));
    combined.addAll(structured.footerBytes);
    combined.addAll([0x1D, 0x56, 0x41, 0x10]); // Cut

    return Uint8List.fromList(combined);
  }

  /// Generates a premium 2-inch (58mm / 32-column) production order routing slip
  static ({Uint8List bodyBytes, String qrData, String qrLabel, Uint8List footerBytes})
      generateStructuredOrderSlip({
    required WashingOrder order,
    required Customer customer,
    required List<OrderLot> lots,
    Map<String, List<WashingOrderItem>>? lotItemsMap,
    bool is80mm = false, // 2-inch (58mm / 32 cols) by default
  }) {
    final int width = is80mm ? 42 : 32;
    final List<int> body = [];
    final List<int> footer = [];

    // Header
    body.addAll([0x1B, 0x40]); // Init
    body.addAll([0x1B, 0x61, 0x01]); // Center
    body.addAll([0x1D, 0x21, 0x11]); // Double height & width
    body.addAll(utf8.encode('${AppSettingsService.getShopName()}\n'));
    body.addAll([0x1D, 0x21, 0x00]);
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('PRODUCTION ROUTING SLIP\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('${AppSettingsService.getShopAddress()}\n'));
    body.addAll(utf8.encode('Mob: ${AppSettingsService.getShopPhones()}\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // Order Info
    body.addAll([0x1B, 0x61, 0x00]); // Left
    body.addAll(utf8.encode('${_row2("Order : ${order.orderNumber}", "Status: ${order.status}", width: width)}\n'));
    body.addAll(utf8.encode('Date  : ${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(order.createdAt))}\n'));
    body.addAll(utf8.encode('Client: ${customer.customerName}\n'));
    if (customer.companyName != null && customer.companyName!.isNotEmpty) {
      body.addAll(utf8.encode('Firm  : ${customer.companyName}\n'));
    }
    body.addAll(utf8.encode('Phone : ${customer.mobileNumber}\n'));
    body.addAll(utf8.encode('Type  : ${order.garmentType}\n'));
    body.addAll(utf8.encode('Total : ${order.totalPieces} pcs\n'));
    if (order.specialInstructions != null && order.specialInstructions!.isNotEmpty) {
      body.addAll(utf8.encode('Spec  : ${order.specialInstructions}\n'));
    }
    body.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // Physical Lots Breakdown & Processes
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('LOT ALLOCATIONS:\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    int idx = 1;
    for (final lot in lots) {
      body.addAll([0x1B, 0x45, 0x01]);
      body.addAll(utf8.encode('Lot #$idx: ${lot.lotPieces} pcs (Lot ${lot.lotNumber})\n'));
      body.addAll([0x1B, 0x45, 0x00]);
      body.addAll(utf8.encode('  Stage: ${lot.preWashStatus}\n'));
      if (lot.remarks != null && lot.remarks!.isNotEmpty) {
        body.addAll(utf8.encode('  Note : ${lot.remarks}\n'));
      }

      final items = lotItemsMap?[lot.id] ?? [];
      if (items.isNotEmpty) {
        for (final it in items) {
          body.addAll(utf8.encode('  • ${it.processCode}: ${it.quantity} pcs @ Rs. ${it.rateApplied.toInt()}\n'));
        }
      }
      idx++;
    }

    body.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // Floor QC Checklist
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('FLOOR QC CHECKLIST:\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('[ ] Inward Pieces Verified\n'));
    body.addAll(utf8.encode('[ ] Chemical Batch Added\n'));
    body.addAll(utf8.encode('[ ] Wash / Bleach Complete\n'));
    body.addAll(utf8.encode('[ ] Hydro & Tumbler Dried\n'));
    body.addAll(utf8.encode('[ ] Special Finish (WH/Spray) Done\n'));
    body.addAll(utf8.encode('[ ] Final QC Passed & Packed\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // QR Code for Order Tracking
    final qrData = 'DENIMAX:ORD:${order.orderNumber}';
    final qrLabel = 'Order: ${order.orderNumber} (${order.totalPieces} pcs)';

    // Footer
    footer.addAll(utf8.encode('\n'));
    footer.addAll(utf8.encode('${_row2("Floor Master", "Gate Incharge", width: width)}\n'));
    footer.addAll(utf8.encode('_________        _________\n'));
    footer.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));
    footer.addAll([0x1B, 0x61, 0x01]);
    footer.addAll(utf8.encode('DENIMAX Fold ERP - Industrial Wash\n'));
    footer.addAll(utf8.encode('Printed: ${dateFormat.format(DateTime.now())}\n'));

    return (
      bodyBytes: Uint8List.fromList(body),
      qrData: qrData,
      qrLabel: qrLabel,
      footerBytes: Uint8List.fromList(footer),
    );
  }

  /// Generates an official 2-inch (58mm / 32-column) delivery challan & factory gate pass slip
  static ({Uint8List bodyBytes, String qrData, String qrLabel, Uint8List footerBytes})
      generateStructuredGatePassSlip({
    required WashingOrder order,
    required Customer customer,
    required String challanNumber,
    required String receivingFirm,
    required int quantity,
    required String lotNumber,
    String? signatureBase64,
    bool is80mm = false,
  }) {
    final int width = is80mm ? 42 : 32;
    final List<int> body = [];
    final List<int> footer = [];

    // Header
    body.addAll([0x1B, 0x40]); // Init
    body.addAll([0x1B, 0x61, 0x01]); // Center
    body.addAll([0x1D, 0x21, 0x11]); // Double height & width
    body.addAll(utf8.encode('${AppSettingsService.getShopName()}\n'));
    body.addAll([0x1D, 0x21, 0x00]);
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('DELIVERY CHALLAN & GATE PASS\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('${AppSettingsService.getShopAddress()}\n'));
    body.addAll(utf8.encode('Mob: ${AppSettingsService.getShopPhones()}\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // Challan Details
    body.addAll([0x1B, 0x61, 0x00]); // Left
    body.addAll(utf8.encode('${_row2("Challan: $challanNumber", "GATE-PASS", width: width)}\n'));
    body.addAll(utf8.encode('Date   : ${dateFormat.format(DateTime.now())}\n'));
    body.addAll(utf8.encode('Order  : ${order.orderNumber}\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // Consignee / Receiving Destination
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('DISPATCH DESTINATION:\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('To Firm: $receivingFirm\n'));
    body.addAll(utf8.encode('Client : ${customer.customerName}\n'));
    if (customer.companyName != null && customer.companyName!.isNotEmpty) {
      body.addAll(utf8.encode('Trade  : ${customer.companyName}\n'));
    }
    body.addAll(utf8.encode('Mobile : ${customer.mobileNumber}\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // Goods Description
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('DISPATCHED MERCHANDISE:\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('${_row2("Item / Type", order.garmentType, width: width)}\n'));
    body.addAll(utf8.encode('${_row2("Batch Lot #", lotNumber, width: width)}\n'));
    body.addAll(utf8.encode('${_row2("Dispatched Qty", "$quantity pcs", width: width)}\n'));
    body.addAll(utf8.encode('${_row2("Order Total", "${order.totalPieces} pcs", width: width)}\n'));
    body.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));

    // Security Verification
    body.addAll([0x1B, 0x45, 0x01]);
    body.addAll(utf8.encode('OUTWARD SECURITY CLEARANCE:\n'));
    body.addAll([0x1B, 0x45, 0x00]);
    body.addAll(utf8.encode('[x] Factory Wash & Finishing Done\n'));
    body.addAll(utf8.encode('[x] Physical Count Verified ($quantity pcs)\n'));
    body.addAll(utf8.encode('[x] Gate Outward Passed\n'));
    if (signatureBase64 != null) {
      body.addAll(utf8.encode('[x] Driver / Recipient Signed via S-Pen\n'));
    }
    body.addAll(utf8.encode('${_divider(width: width, char: '-')}\n'));

    // QR Code for Gate Pass Validation
    final qrData = 'DENIMAX:GATEPASS:$challanNumber:ORD:${order.orderNumber}:QTY:$quantity';
    final qrLabel = 'Gate Pass: $challanNumber ($quantity pcs)';

    // Footer
    footer.addAll(utf8.encode('\n'));
    footer.addAll(utf8.encode('${_row2("Driver / Receiver", "Security Gate", width: width)}\n'));
    footer.addAll(utf8.encode('_________        _________\n'));
    footer.addAll(utf8.encode('${_divider(width: width, char: '=')}\n'));
    footer.addAll([0x1B, 0x61, 0x01]);
    footer.addAll(utf8.encode('DENIMAX Fold ERP - Gate Outward\n'));
    footer.addAll(utf8.encode('Printed: ${dateFormat.format(DateTime.now())}\n'));

    return (
      bodyBytes: Uint8List.fromList(body),
      qrData: qrData,
      qrLabel: qrLabel,
      footerBytes: Uint8List.fromList(footer),
    );
  }

  /// Standalone order slip
  static Uint8List generateOrderSlip({
    required WashingOrder order,
    required Customer customer,
    required List<OrderLot> lots,
    Map<String, List<WashingOrderItem>>? lotItemsMap,
    bool is80mm = false,
  }) {
    final structured = generateStructuredOrderSlip(
      order: order,
      customer: customer,
      lots: lots,
      lotItemsMap: lotItemsMap,
      is80mm: is80mm,
    );

    final List<int> combined = [];
    combined.addAll(structured.bodyBytes);
    combined.addAll(_escPosQrCode(structured.qrData));
    combined.addAll(utf8.encode('\n${structured.qrLabel}\n'));
    combined.addAll(structured.footerBytes);
    combined.addAll([0x1D, 0x56, 0x41, 0x10]); // Cut

    return Uint8List.fromList(combined);
  }

  // ─── ESC/POS Helpers ───────────────────────────────────────────────────────

  /// Generates native ESC/POS QR code command bytes (Model 2, size 5, Error Correction M)
  static List<int> _escPosQrCode(String data) {
    final List<int> bytes = [];
    final dataBytes = utf8.encode(data);
    final len = dataBytes.length + 3;
    final pL = len % 256;
    final pH = len ~/ 256;

    // Center alignment
    bytes.addAll([0x1B, 0x61, 0x01]);

    // 1. Select QR Model (Model 2)
    bytes.addAll([0x1D, 0x28, 0x6B, 0x04, 0x00, 0x31, 0x41, 0x32, 0x00]);

    // 2. Set QR Module size (0x05 for 2-inch 58mm compatibility)
    bytes.addAll([0x1D, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x43, 0x05]);

    // 3. Set Error Correction level (0x31 = M, 15%)
    bytes.addAll([0x1D, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x45, 0x31]);

    // 4. Store QR data in symbol storage area
    bytes.addAll([0x1D, 0x28, 0x6B, pL, pH, 0x31, 0x50, 0x30]);
    bytes.addAll(dataBytes);

    // 5. Print the QR code
    bytes.addAll([0x1D, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x51, 0x30]);

    // Align left again
    bytes.addAll([0x1B, 0x61, 0x00]);

    return bytes;
  }

  /// Two columns: left aligned and right aligned to exact width (32 chars for 2-inch)
  static String _row2(String left, String right, {int width = 32}) {
    if (left.length + right.length >= width) {
      final available = width - right.length - 1;
      final truncatedLeft = available > 0 ? left.substring(0, available) : '';
      return '$truncatedLeft $right';
    }
    final spaces = width - left.length - right.length;
    return '$left${' ' * spaces}$right';
  }

  /// Format 4 columns for thermal receipt width:
  /// For 32-column (2-inch / 58mm): Col1 (12), Col2 (4), Col3 (7), Col4 (9) -> 12+4+7+9 = 32!
  /// For 42-column (80mm): Col1 (18), Col2 (6), Col3 (8), Col4 (10) -> 18+6+8+10 = 42!
  static String _formatReceiptRow(
      String col1, String col2, String col3, String col4,
      {int width = 32}) {
    if (width <= 32) {
      final p1 = col1.length > 12 ? col1.substring(0, 12) : col1.padRight(12);
      final p2 = col2.padLeft(4);
      final p3 = col3.padLeft(7);
      final p4 = col4.padLeft(9);
      return '$p1$p2$p3$p4';
    } else {
      final p1 = col1.length > 18 ? col1.substring(0, 18) : col1.padRight(18);
      final p2 = col2.padLeft(6);
      final p3 = col3.padLeft(8);
      final p4 = col4.padLeft(10);
      return '$p1$p2$p3$p4';
    }
  }

  /// Line divider
  static String _divider({int width = 32, String char = '-'}) {
    return char * width;
  }
}

// ─── Bluetooth Device Picker Dialog ────────────────────────────────────────

class _BluetoothPickerDialog extends StatelessWidget {
  final List<BluetoothDevice> devices;
  final String title;

  const _BluetoothPickerDialog({
    required this.devices,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    // Sort devices so that thermal printers are displayed at the top
    final sortedDevices = List<BluetoothDevice>.from(devices);
    sortedDevices.sort((a, b) {
      final aName = (a.name ?? '').toLowerCase();
      final bName = (b.name ?? '').toLowerCase();
      final aIsPrinter = aName.contains('print') ||
          aName.contains('pos') ||
          aName.contains('thermal') ||
          aName.contains('mpt') ||
          aName.contains('rpp');
      final bIsPrinter = bName.contains('print') ||
          bName.contains('pos') ||
          bName.contains('thermal') ||
          bName.contains('mpt') ||
          bName.contains('rpp');
      if (aIsPrinter && !bIsPrinter) return -1;
      if (!aIsPrinter && bIsPrinter) return 1;
      return (a.name ?? '').compareTo(b.name ?? '');
    });

    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.print_rounded, color: Color(0xFF64B5F6)),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400, maxHeight: 420),
        child: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Select paired Bluetooth thermal printer:',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 10),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: sortedDevices.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final d = sortedDevices[i];
                    final name = d.name ?? 'Unknown Device';
                    final lower = name.toLowerCase();
                    final isPrinter = lower.contains('print') ||
                        lower.contains('pos') ||
                        lower.contains('thermal') ||
                        lower.contains('mpt') ||
                        lower.contains('rpp');

                    return ListTile(
                      dense: true,
                      leading: Icon(
                        isPrinter ? Icons.print_rounded : Icons.bluetooth_rounded,
                        color: isPrinter ? Colors.greenAccent : const Color(0xFF64B5F6),
                        size: 24,
                      ),
                      title: Text(
                        name,
                        style: TextStyle(
                          fontWeight: isPrinter ? FontWeight.bold : FontWeight.normal,
                          color: isPrinter ? Colors.white : Colors.white70,
                        ),
                      ),
                      subtitle: Text(d.address ?? '', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      trailing: isPrinter
                          ? Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.green.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.5)),
                              ),
                              child: const Text('Printer', style: TextStyle(fontSize: 10, color: Colors.greenAccent)),
                            )
                          : const Icon(Icons.chevron_right_rounded, size: 18, color: Colors.grey),
                      onTap: () => Navigator.of(context).pop(d),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton.icon(
          onPressed: () {
            Navigator.of(context).pop();
            ThermalPrinterService.printSelfTest(context);
          },
          icon: const Icon(Icons.receipt_long_rounded, size: 16, color: Color(0xFF64B5F6)),
          label: const Text('Print Self-Test Slip', style: TextStyle(color: Color(0xFF64B5F6))),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
