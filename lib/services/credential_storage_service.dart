import 'dart:developer' as developer;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Service responsible for managing database credentials securely
/// via the operating system's native keychain/credential manager.
class CredentialStorageService({FlutterSecureStorage? storage}) {
  static const String _dbPassKey = 'db_pass';
  static const String keychainServiceName = 'dev.dbroles.postgresql';

  /// Uses macOS Data Protection Keychain strictly (`usesDataProtectionKeychain: true`)
  /// with an app-scoped service name so macOS never shows the legacy "login" keychain
  /// ACL password dialog.
  static const MacOsOptions macOsOptions = MacOsOptions(
    accountName: keychainServiceName,
    accessibility: KeychainAccessibility.first_unlock,
    usesDataProtectionKeychain: true,
  );

  final FlutterSecureStorage _storage = storage ??
      const FlutterSecureStorage(
        mOptions: macOsOptions,
      );

  /// Builds a canonical key for scoping credentials to a specific connection.
  static String connectionStorageKey({
    required String host,
    required int port,
    required String database,
    required String username,
  }) =>
      '$host:$port:$username:$database';

  static String _scopedKey(String connectionKey) => '${_dbPassKey}_$connectionKey';

  /// Retrieves the stored database password, or `null` if not found or on error.
  /// If [connectionKey] is provided, checks the connection-specific key first
  /// and falls back to the active default password key.
  Future<String?> getPassword({String? connectionKey, bool fallbackToDefault = true}) async {
    try {
      if (connectionKey != null && connectionKey.isNotEmpty) {
        final scopedValue = await _storage.read(
          key: _scopedKey(connectionKey),
          mOptions: macOsOptions,
        );
        if (scopedValue != null && scopedValue.isNotEmpty) {
          return scopedValue;
        }
        if (!fallbackToDefault) {
          return null;
        }
      }
      final value = await _storage.read(key: _dbPassKey, mOptions: macOsOptions);
      if (value == null || value.isEmpty) {
        return null;
      }
      return value;
    } catch (e, st) {
      developer.log('Error reading password from secure storage', error: e, stackTrace: st);
      return null;
    }
  }

  /// Securely stores the database password.
  Future<void> savePassword(String password, {String? connectionKey}) async {
    try {
      await _storage.write(key: _dbPassKey, value: password, mOptions: macOsOptions);
      if (connectionKey != null && connectionKey.isNotEmpty) {
        await _storage.write(
          key: _scopedKey(connectionKey),
          value: password,
          mOptions: macOsOptions,
        );
      }
    } catch (e, st) {
      developer.log('Error saving password to secure storage', error: e, stackTrace: st);
    }
  }

  Future<void> _deleteSingleKey(String key) async {
    try {
      await _storage.delete(key: key, mOptions: macOsOptions);
    } catch (e, st) {
      developer.log('Error deleting password from secure storage', error: e, stackTrace: st);
    }
  }

  /// Deletes the stored database password from secure storage.
  Future<void> deletePassword({String? connectionKey, bool onlyScoped = false}) async {
    if (!onlyScoped) {
      await _deleteSingleKey(_dbPassKey);
    }
    if (connectionKey != null && connectionKey.isNotEmpty) {
      await _deleteSingleKey(_scopedKey(connectionKey));
    }
  }
}
