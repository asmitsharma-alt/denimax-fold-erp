import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettingsService {
  static const String _keyUpiId = 'app_settings_upi_id';
  static const String _keyPayeeName = 'app_settings_payee_name';
  static const String _keyShopName = 'app_settings_shop_name';
  static const String _keyShopAddress = 'app_settings_shop_address';
  static const String _keyShopPhones = 'app_settings_shop_phones';

  static const String defaultUpiId = '6205819401@upi';
  static const String defaultPayeeName = 'DENIMAX';
  static const String defaultShopName = 'DENIMAX GARMENT WASHING PLANT';
  static const String defaultShopAddress = 'LAL GUTAWA, NEAR GUTAWA BANDH, RANCHI';
  static const String defaultShopPhones = '6205819401 / 9939336939 / 9308547652';

  static SharedPreferences? _prefs;
  static String _cachedUpiId = defaultUpiId;
  static String _cachedPayeeName = defaultPayeeName;
  static String _cachedShopName = defaultShopName;
  static String _cachedShopAddress = defaultShopAddress;
  static String _cachedShopPhones = defaultShopPhones;

  static Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      _cachedUpiId = _prefs?.getString(_keyUpiId) ?? defaultUpiId;
      _cachedPayeeName = _prefs?.getString(_keyPayeeName) ?? defaultPayeeName;
      _cachedShopName = _prefs?.getString(_keyShopName) ?? defaultShopName;
      _cachedShopAddress = _prefs?.getString(_keyShopAddress) ?? defaultShopAddress;
      _cachedShopPhones = _prefs?.getString(_keyShopPhones) ?? defaultShopPhones;
    } catch (_) {}
  }

  static String getUpiId() {
    return _prefs?.getString(_keyUpiId) ?? _cachedUpiId;
  }

  static Future<void> setUpiId(String upiId) async {
    final clean = upiId.trim();
    if (clean.isEmpty) return;
    _cachedUpiId = clean;
    try {
      _prefs ??= await SharedPreferences.getInstance();
      await _prefs!.setString(_keyUpiId, clean);
    } catch (_) {}
  }

  static String getPayeeName() {
    return _prefs?.getString(_keyPayeeName) ?? _cachedPayeeName;
  }

  static Future<void> setPayeeName(String name) async {
    final clean = name.trim();
    if (clean.isEmpty) return;
    _cachedPayeeName = clean;
    try {
      _prefs ??= await SharedPreferences.getInstance();
      await _prefs!.setString(_keyPayeeName, clean);
    } catch (_) {}
  }

  static String getShopName() {
    return _prefs?.getString(_keyShopName) ?? _cachedShopName;
  }

  static Future<void> setShopName(String name) async {
    final clean = name.trim();
    if (clean.isEmpty) return;
    _cachedShopName = clean;
    try {
      _prefs ??= await SharedPreferences.getInstance();
      await _prefs!.setString(_keyShopName, clean);
    } catch (_) {}
  }

  static String getShopAddress() {
    return _prefs?.getString(_keyShopAddress) ?? _cachedShopAddress;
  }

  static Future<void> setShopAddress(String address) async {
    final clean = address.trim();
    if (clean.isEmpty) return;
    _cachedShopAddress = clean;
    try {
      _prefs ??= await SharedPreferences.getInstance();
      await _prefs!.setString(_keyShopAddress, clean);
    } catch (_) {}
  }

  static String getShopPhones() {
    return _prefs?.getString(_keyShopPhones) ?? _cachedShopPhones;
  }

  static Future<void> setShopPhones(String phones) async {
    final clean = phones.trim();
    if (clean.isEmpty) return;
    _cachedShopPhones = clean;
    try {
      _prefs ??= await SharedPreferences.getInstance();
      await _prefs!.setString(_keyShopPhones, clean);
    } catch (_) {}
  }

  /// Generates a strict NPCI-compliant dynamic UPI QR URI with a locked, non-editable amount.
  /// Specifications:
  /// - `am`: Exact 2-decimal amount (e.g. 1250.00).
  /// - `mode=02`: Signals a dynamic transaction QR.
  /// - `tr`: Unique transaction reference ID (invoice/order identifier).
  /// - Strictly omits `mam` (Minimum Amount) so UPI apps lock the amount field.
  static String buildLockedUpiUri({
    String? upiId,
    String? payeeName,
    required double amount,
    required String referenceId,
    String? transactionNote,
  }) {
    final effectiveUpi = (upiId != null && upiId.trim().isNotEmpty)
        ? upiId.trim()
        : getUpiId();
    final effectivePayee = (payeeName != null && payeeName.trim().isNotEmpty)
        ? payeeName.trim()
        : getPayeeName();

    final cleanAmount = amount <= 0 ? 0.0 : amount;
    final formattedAmount = cleanAmount.toStringAsFixed(2);

    final cleanRef = referenceId.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '');
    final effectiveRef = cleanRef.isNotEmpty
        ? (cleanRef.length > 35 ? cleanRef.substring(0, 35) : cleanRef)
        : 'INV${DateTime.now().millisecondsSinceEpoch}';

    final effectiveNote = transactionNote ?? 'Bill $effectiveRef';

    final encodedPayee = Uri.encodeComponent(effectivePayee);
    final encodedNote = Uri.encodeComponent(effectiveNote);

    return 'upi://pay?pa=$effectiveUpi&pn=$encodedPayee&tr=$effectiveRef&am=$formattedAmount&cu=INR&mode=02&tn=$encodedNote';
  }
}

final upiIdProvider = NotifierProvider<UpiIdNotifier, String>(UpiIdNotifier.new);

class UpiIdNotifier extends Notifier<String> {
  @override
  String build() {
    return AppSettingsService.getUpiId();
  }

  Future<void> updateUpiId(String newUpi) async {
    await AppSettingsService.setUpiId(newUpi);
    state = AppSettingsService.getUpiId();
  }
}

class ShopInfo {
  final String shopName;
  final String shopAddress;
  final String shopPhones;

  const ShopInfo({
    required this.shopName,
    required this.shopAddress,
    required this.shopPhones,
  });
}

final shopInfoProvider = NotifierProvider<ShopInfoNotifier, ShopInfo>(ShopInfoNotifier.new);

class ShopInfoNotifier extends Notifier<ShopInfo> {
  @override
  ShopInfo build() {
    return ShopInfo(
      shopName: AppSettingsService.getShopName(),
      shopAddress: AppSettingsService.getShopAddress(),
      shopPhones: AppSettingsService.getShopPhones(),
    );
  }

  Future<void> updateShopInfo({
    required String name,
    required String address,
    required String phones,
  }) async {
    await AppSettingsService.setShopName(name);
    await AppSettingsService.setShopAddress(address);
    await AppSettingsService.setShopPhones(phones);
    state = ShopInfo(
      shopName: AppSettingsService.getShopName(),
      shopAddress: AppSettingsService.getShopAddress(),
      shopPhones: AppSettingsService.getShopPhones(),
    );
  }
}
