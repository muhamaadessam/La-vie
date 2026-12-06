import 'package:la_vie/core/network/api_client.dart';
import 'package:la_vie/core/storage/token_storage.dart';
import 'package:la_vie/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:la_vie/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:la_vie/features/auth/domain/repositories/auth_repository.dart';
import 'package:la_vie/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:la_vie/features/auth/domain/usecases/sign_up_usecase.dart';

/// Composition root: the only place where the dependency graph is wired together.
/// Features receive their collaborators through constructors.
class Injection {
  Injection._();

  static final ApiClient _apiClient = ApiClient();
  static final TokenStorage _tokenStorage = TokenStorage();

  static final AuthRepository _authRepository = AuthRepositoryImpl(
    remote: AuthRemoteDataSource(_apiClient),
    tokenStorage: _tokenStorage,
  );

  static final SignInUseCase signIn = SignInUseCase(_authRepository);
  static final SignUpUseCase signUp = SignUpUseCase(_authRepository);
}
