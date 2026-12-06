import 'package:la_vie/Shared/Network/Local/cash_helper.dart';

/// Persists the auth tokens.
///
/// Uses the same storage keys as the legacy code so that screens which have not
/// been migrated yet keep reading the same access token.
class TokenStorage {
  static const _accessTokenKey = 'accessToken';
  static const _refreshTokenKey = 'refreshToken';

  String? get accessToken => CashHelper.get(key: _accessTokenKey) as String?;

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await CashHelper.put(key: _accessTokenKey, value: accessToken);
    await CashHelper.put(key: _refreshTokenKey, value: refreshToken);
  }
}
