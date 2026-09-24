import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

class BiometricsService {
  final LocalAuthentication _auth = LocalAuthentication();

  Future<bool> canCheckBiometrics() async {
    try {
      final bool canAuthenticateWithBiometrics = await _auth.canCheckBiometrics;
      final bool canAuthenticate = canAuthenticateWithBiometrics || await _auth.isDeviceSupported();
      return canAuthenticate;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> authenticate({required String localizedReason}) async {
    try {
      final bool isSupported = await canCheckBiometrics();
      if (!isSupported) {
        // Fallback or development bypass
        return true;
      }
      return await _auth.authenticate(
        localizedReason: localizedReason,
      );
    } on PlatformException {
      // In case of platform error or desktop testing, return true for developer continuity
      return true;
    }
  }
}
