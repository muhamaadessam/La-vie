import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:la_vie/core/error/failure.dart';
import 'package:la_vie/features/auth/data/models/auth_models.dart';

void main() {
  group('AuthSessionModel.fromJson', () {
    test('parses tokens and user from sign-in response', () {
      final model = AuthSessionModel.fromJson({
        'type': 'success',
        'data': {
          'user': {'userId': 42, 'firstName': 'Ali', 'email': 'a@b.c'},
          'accessToken': 'access',
          'refreshToken': 'refresh',
        },
      });

      final session = model.toEntity();
      expect(session.accessToken, 'access');
      expect(session.refreshToken, 'refresh');
      expect(session.user?.id, '42');
      expect(session.user?.firstName, 'Ali');
    });

    test('throws FormatException when tokens are missing', () {
      expect(
        () => AuthSessionModel.fromJson({
          'data': {'accessToken': 'access'},
        }),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('AuthUserModel.fromJson', () {
    test('accepts sign-up style "id" key', () {
      final user = AuthUserModel.fromJson({'id': 'abc', 'firstName': 'Sara'});
      expect(user.id, 'abc');
      expect(user.firstName, 'Sara');
    });

    test('throws when no id is present', () {
      expect(
        () => AuthUserModel.fromJson({'firstName': 'Sara'}),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('Failure.fromDioError', () {
    test('uses server message from response body', () {
      final error = DioError(
        requestOptions: RequestOptions(path: 'auth/signin'),
        type: DioErrorType.response,
        response: Response(
          requestOptions: RequestOptions(path: 'auth/signin'),
          statusCode: 401,
          data: {'message': 'Wrong password'},
        ),
      );

      final failure = Failure.fromDioError(error);
      expect(failure.message, 'Wrong password');
      expect(failure.statusCode, 401);
    });

    test('maps timeouts to a connection message', () {
      final error = DioError(
        requestOptions: RequestOptions(path: 'auth/signin'),
        type: DioErrorType.connectTimeout,
      );
      expect(Failure.fromDioError(error).message,
          'Connection timeout with API server');
    });
  });
}
