import 'package:flutter_test/flutter_test.dart';
import 'package:la_vie/Shared/Network/Local/cash_helper.dart';
import 'package:la_vie/core/storage/token_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('hasSession is false when nothing is stored', () async {
    SharedPreferences.setMockInitialValues({});
    await CashHelper.init();

    expect(TokenStorage().hasSession, isFalse);
  });

  test('hasSession is true after tokens are saved, false after clear', () async {
    SharedPreferences.setMockInitialValues({});
    await CashHelper.init();
    final storage = TokenStorage();

    await storage.saveTokens(accessToken: 'access', refreshToken: 'refresh');
    expect(storage.hasSession, isTrue);

    await storage.clear();
    expect(storage.hasSession, isFalse);
    expect(storage.accessToken, isNull);
  });
}
