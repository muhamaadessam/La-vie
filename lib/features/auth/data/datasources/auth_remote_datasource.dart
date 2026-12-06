import 'package:la_vie/core/network/api_client.dart';

import '../models/auth_models.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._client);

  static const _signInPath = 'auth/signin';
  static const _signUpPath = 'auth/signup';

  final ApiClient _client;

  Future<AuthSessionModel> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _client.post(
      _signInPath,
      data: {'email': email, 'password': password},
    );
    return AuthSessionModel.fromJson(_asJsonMap(response.data));
  }

  Future<AuthUserModel> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    final response = await _client.post(
      _signUpPath,
      data: {
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
      },
    );
    final body = _asJsonMap(response.data);
    final user = body['user'];
    if (user is! Map<String, dynamic>) {
      throw const FormatException('Missing "user" in sign-up response');
    }
    return AuthUserModel.fromJson(user);
  }

  static Map<String, dynamic> _asJsonMap(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data;
    }
    throw const FormatException('Expected a JSON object from server');
  }
}
