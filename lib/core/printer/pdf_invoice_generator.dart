import 'dart:typed_data';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../database/app_database.dart';
import '../services/app_settings_service.dart';

class PdfInvoiceGenerator {
  static final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: 'Rs. ', decimalDigits: 2);
  static final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  static Future<Uint8List> generateInvoicePdf({
    required Invoice invoice,
    required Customer customer,
    required WashingOrder order,
    required List<OrderLot> lots,
    required Map<String, List<WashingOrderItem>> lotItemsMap,
    int? billedPieces,
    Map<String, int>? lotBilledPieces,
    String? upiId,
  }) async {
    final pdf = pw.Document();
    final effectiveUpiId = (upiId != null && upiId.trim().isNotEmpty)
        ? upiId.trim()
        : AppSettingsService.getUpiId();
    final upiPayload = AppSettingsService.buildLockedUpiUri(
      upiId: effectiveUpiId,
      amount: invoice.finalTotal,
      referenceId: invoice.invoiceNumber,
      transactionNote: 'Invoice ${invoice.invoiceNumber}',
    );

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        AppSettingsService.getShopName(),
                        style: pw.TextStyle(
                          fontSize: 18,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.blue900,
                        ),
                      ),
                      pw.Text(
                        'Industrial Denim Washing & Garment Finishing',
                        style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                      ),
                      pw.Text(
                        AppSettingsService.getShopAddress(),
                        style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                      ),
                      pw.Text(
                        'Mob: ${AppSettingsService.getShopPhones()}',
                        style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                      ),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Container(
                        padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: pw.BoxDecoration(
                          color: PdfColors.blue900,
                          borderRadius: pw.BorderRadius.circular(4),
                        ),
                        child: pw.Text(
                          'TAX INVOICE',
                          style: pw.TextStyle(
                            color: PdfColors.white,
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text('Invoice #: ${invoice.invoiceNumber}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      if (invoice.challanNumber != null && invoice.challanNumber!.trim().isNotEmpty)
                        pw.Text('Challan #: ${invoice.challanNumber}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.blue800)),
                      pw.Text('Date: ${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(invoice.invoiceDate))}'),
                      pw.Text('Status: ${invoice.status}', style: pw.TextStyle(color: invoice.status == 'Paid' ? PdfColors.green800 : PdfColors.red800)),
                    ],
                  ),
                ],
              ),
              pw.Divider(thickness: 1.5, color: PdfColors.blue900),
              pw.SizedBox(height: 12),

              // Customer & Order Info
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    child: pw.Container(
                      padding: const pw.EdgeInsets.all(10),
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: PdfColors.grey300),
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text('BILLED TO:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10, color: PdfColors.grey700)),
                          pw.SizedBox(height: 4),
                          pw.Text(customer.customerName, style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
                          if (customer.companyName != null) pw.Text(customer.companyName!),
                          pw.Text('Mobile: ${customer.mobileNumber}'),
                          if (customer.gstNumber != null) pw.Text('GSTIN: ${customer.gstNumber!}'),
                          if (customer.address != null) pw.Text('Address: ${customer.address!}'),
                        ],
                      ),
                    ),
                  ),
                  pw.SizedBox(width: 16),
                  pw.Expanded(
                    child: pw.Container(
                      padding: const pw.EdgeInsets.all(10),
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: PdfColors.grey300),
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text('ORDER DETAILS:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10, color: PdfColors.grey700)),
                          pw.SizedBox(height: 4),
                          pw.Text('Order #: ${order.orderNumber}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                          if (invoice.challanNumber != null && invoice.challanNumber!.trim().isNotEmpty)
                            pw.Text('Dispatch Challan: ${invoice.challanNumber}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.blue800)),
                          pw.Text('Garment Type: ${order.garmentType}'),
                          if (billedPieces != null && billedPieces != order.totalPieces) ...[
                            pw.Text('Billed Pieces: $billedPieces pcs', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.blue800)),
                            pw.Text('Order Intake: ${order.totalPieces} pcs', style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
                          ] else ...[
                            pw.Text('Total Pieces: ${order.totalPieces} pcs'),
                          ],
                          pw.Text('Physical Lots: ${lots.length} lot(s)'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              pw.SizedBox(height: 16),

              // Itemized Table grouped by Lot
              pw.Text('LOT ALLOCATIONS & WASHING CHARGES', style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold, color: PdfColors.blue900)),
              pw.SizedBox(height: 6),

              pw.Table(
                border: pw.TableBorder.all(color: PdfColors.grey300),
                columnWidths: {
                  0: const pw.FlexColumnWidth(2),
                  1: const pw.FlexColumnWidth(3),
                  2: const pw.FlexColumnWidth(2),
                  3: const pw.FlexColumnWidth(2),
                  4: const pw.FlexColumnWidth(2),
                },
                children: [
                  pw.TableRow(
                    decoration: const pw.BoxDecoration(color: PdfColors.grey200),
                    children: [
                      _th('Lot #'),
                      _th('Process / Treatment'),
                      _th('Quantity'),
                      _th('Rate (Rs.)'),
                      _th('Total (Rs.)'),
                    ],
                  ),
                  ...lots.where((lot) {
                    if (lotBilledPieces == null) return true;
                    return (lotBilledPieces[lot.id] ?? 0) > 0;
                  }).expand((lot) {
                    final items = lotItemsMap[lot.id] ?? [];
                    final lotPcs = lotBilledPieces?[lot.id] ?? lot.lotPieces;
                    return items.map((item) {
                      return pw.TableRow(
                        children: [
                          _td('Lot ${lot.lotNumber} ($lotPcs pcs)\n(${lot.preWashStatus})'),
                          _td(item.processCode),
                          _td('${item.quantity} pcs', align: pw.TextAlign.center),
                          _td(item.rateApplied.toStringAsFixed(2), align: pw.TextAlign.right),
                          _td(item.totalAmount.toStringAsFixed(2), align: pw.TextAlign.right),
                        ],
                      );
                    });
                  }),
                ],
              ),
              pw.SizedBox(height: 16),

              // Totals & Dynamic UPI QR
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  // Dynamic UPI QR
                  pw.Container(
                    padding: const pw.EdgeInsets.all(10),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.grey300),
                      borderRadius: pw.BorderRadius.circular(4),
                    ),
                    child: pw.Row(
                      children: [
                        pw.BarcodeWidget(
                          barcode: pw.Barcode.qrCode(),
                          data: upiPayload,
                          width: 80,
                          height: 80,
                        ),
                        pw.SizedBox(width: 10),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text('Scan to Pay via UPI', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10)),
                            pw.Text('UPI ID: $effectiveUpiId', style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
                            pw.Text('Amount: ${currencyFormat.format(invoice.finalTotal)}', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: PdfColors.blue900)),
                            pw.Text('GPay / PhonePe / Paytm / BHIM', style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Financial Breakdown
                  pw.Container(
                    width: 220,
                    child: pw.Column(
                      children: [
                        _totalRow('Subtotal:', currencyFormat.format(invoice.subtotal)),
                        if (invoice.discountAmount > 0)
                          _totalRow('Discount:', '- ${currencyFormat.format(invoice.discountAmount)}'),
                        if (invoice.taxAmount > 0)
                          _totalRow('Tax / GST:', '+ ${currencyFormat.format(invoice.taxAmount)}'),
                        pw.Divider(color: PdfColors.grey400),
                        _totalRow('Final Total:', currencyFormat.format(invoice.finalTotal), isBold: true, fontSize: 13),
                      ],
                    ),
                  ),
                ],
              ),

              pw.Spacer(),
              pw.Divider(color: PdfColors.grey400),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Generated offline via DENIMAX Fold ERP', style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
                  pw.Text('Authorized Signatory: ___________________', style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey800)),
                ],
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  static pw.Widget _th(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(6),
      child: pw.Text(text, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9)),
    );
  }

  static pw.Widget _td(String text, {pw.TextAlign align = pw.TextAlign.left}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(6),
      child: pw.Text(text, textAlign: align, style: const pw.TextStyle(fontSize: 9)),
    );
  }

  static pw.Widget _totalRow(String label, String value, {bool isBold = false, double fontSize = 10}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label, style: pw.TextStyle(fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal, fontSize: fontSize)),
          pw.Text(value, style: pw.TextStyle(fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal, fontSize: fontSize, color: isBold ? PdfColors.blue900 : PdfColors.black)),
        ],
      ),
    );
  }

  static Future<void> printOrShareInvoice({
    required Invoice invoice,
    required Customer customer,
    required WashingOrder order,
    required List<OrderLot> lots,
    required Map<String, List<WashingOrderItem>> lotItemsMap,
    int? billedPieces,
    Map<String, int>? lotBilledPieces,
    String? upiId,
  }) async {
    final pdfBytes = await generateInvoicePdf(
      invoice: invoice,
      customer: customer,
      order: order,
      lots: lots,
      lotItemsMap: lotItemsMap,
      billedPieces: billedPieces,
      lotBilledPieces: lotBilledPieces,
      upiId: upiId,
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdfBytes,
      name: 'DENIMAX_Invoice_${invoice.invoiceNumber}.pdf',
    );
  }

  /// Directly opens the native Android share sheet (WhatsApp, Email, Drive, etc.)
  static Future<void> shareInvoicePdf({
    required Invoice invoice,
    required Customer customer,
    required WashingOrder order,
    required List<OrderLot> lots,
    required Map<String, List<WashingOrderItem>> lotItemsMap,
    int? billedPieces,
    Map<String, int>? lotBilledPieces,
    String? upiId,
  }) async {
    final pdfBytes = await generateInvoicePdf(
      invoice: invoice,
      customer: customer,
      order: order,
      lots: lots,
      lotItemsMap: lotItemsMap,
      billedPieces: billedPieces,
      lotBilledPieces: lotBilledPieces,
      upiId: upiId,
    );

    await Printing.sharePdf(
      bytes: pdfBytes,
      filename: 'DENIMAX_Invoice_${invoice.invoiceNumber}.pdf',
    );
  }
}
