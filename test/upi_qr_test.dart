import 'package:denimax_fold_erp/core/services/app_settings_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('UPI QR Code Fixed Amount Tests', () {
    test('buildLockedUpiUri creates strict NPCI URI with locked amount and no mam', () {
      final uriStr = AppSettingsService.buildLockedUpiUri(
        upiId: '6205819401@upi',
        payeeName: 'DENIMAX',
        amount: 1450.50,
        referenceId: 'INV-2026-0042',
        transactionNote: 'Bill INV-2026-0042',
      );

      // Verify scheme
      expect(uriStr.startsWith('upi://pay?'), isTrue);

      // Parse query string
      final uri = Uri.parse(uriStr);
      expect(uri.scheme, equals('upi'));
      expect(uri.host, equals('pay'));

      // Verify mandatory parameters
      expect(uri.queryParameters['pa'], equals('6205819401@upi'));
      expect(uri.queryParameters['pn'], equals('DENIMAX'));
      expect(uri.queryParameters['cu'], equals('INR'));

      // Verify exact locked amount formatted to 2 decimals
      expect(uri.queryParameters['am'], equals('1450.50'));

      // Crucial: mam (minimum amount) must NEVER be present so customer cannot modify amount
      expect(uri.queryParameters.containsKey('mam'), isFalse);

      // Crucial: mode must be 02 (Dynamic QR Code)
      expect(uri.queryParameters['mode'], equals('02'));

      // Crucial: tr (transaction reference) must be sanitized and present
      expect(uri.queryParameters['tr'], equals('INV-2026-0042'));
    });

    test('buildLockedUpiUri formats whole integer amounts with .00 decimals', () {
      final uriStr = AppSettingsService.buildLockedUpiUri(
        amount: 2500,
        referenceId: 'ORD-101',
      );

      final uri = Uri.parse(uriStr);
      expect(uri.queryParameters['am'], equals('2500.00'));
      expect(uri.queryParameters.containsKey('mam'), isFalse);
      expect(uri.queryParameters['mode'], equals('02'));
    });
  });
}
