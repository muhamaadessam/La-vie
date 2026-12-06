import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:la_vie/core/error/result.dart';

import '../../domain/entities/auth_session.dart';
import '../../domain/usecases/sign_in_usecase.dart';
import 'auth_form_state.dart';

class SignInCubit extends Cubit<AuthFormState> {
  SignInCubit(this._signIn) : super(const AuthFormState());

  final SignInUseCase _signIn;

  Future<void> submit({required String email, required String password}) async {
    if (state.isLoading) return;

    emit(const AuthFormState(status: FormStatus.loading));
    final result = await _signIn(email: email, password: password);
    if (isClosed) return;

    if (result is Success<AuthSession>) {
      emit(const AuthFormState(status: FormStatus.success));
    } else if (result is Err<AuthSession>) {
      emit(AuthFormState(
        status: FormStatus.failure,
        errorMessage: result.failure.message,
      ));
    }
  }
}
