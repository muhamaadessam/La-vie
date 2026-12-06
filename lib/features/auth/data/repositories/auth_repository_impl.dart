import 'package:dio/dio.dart';
import 'package:la_vie/core/error/failure.dart';
import 'package:la_vie/core/error/result.dart';
import 'package:la_vie/core/storage/token_storage.dart';

import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required AuthRemoteDataSource remote,
    required TokenStorage tokenStorage,
  })  : _remote = remote,
        _tokenStorage = tokenStorage;

  final AuthRemoteDataSource _remote;
  final TokenStorage _tokenStorage;

  @override
  Future<Result<AuthSession>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final model = await _remote.signIn(email: email, password: password);
      await _tokenStorage.saveTokens(
        accessToken: model.accessToken,
        refreshToken: model.refreshToken,
      );
      return Success(model.toEntity());
    } on DioError catch (error) {
      return Err(Failure.fromDioError(error));
    } on FormatException {
      return const Err(Failure.unexpectedResponse());
    }
  }

  @override
  Future<Result<AuthUser>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final model = await _remote.signUp(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
      );
      return Success(model.toEntity());
    } on DioError catch (error) {
      return Err(Failure.fromDioError(error));
    } on FormatException {
      return const Err(Failure.unexpectedResponse());
    }
  }
}
