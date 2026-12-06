import 'package:la_vie/core/error/result.dart';

import '../entities/auth_session.dart';
import '../entities/auth_user.dart';

abstract class AuthRepository {
  Future<Result<AuthSession>> signIn({
    required String email,
    required String password,
  });

  Future<Result<AuthUser>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  });
}
