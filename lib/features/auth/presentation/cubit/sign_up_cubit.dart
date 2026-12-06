import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:la_vie/core/error/result.dart';

import '../../domain/entities/auth_user.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import 'auth_form_state.dart';

class SignUpCubit extends Cubit<AuthFormState> {
  SignUpCubit(this._signUp) : super(const AuthFormState());

  final SignUpUseCase _signUp;

  Future<void> submit({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    if (state.isLoading) return;

    emit(const AuthFormState(status: FormStatus.loading));
    final result = await _signUp(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
    );
    if (isClosed) return;

    if (result is Success<AuthUser>) {
      emit(const AuthFormState(status: FormStatus.success));
    } else if (result is Err<AuthUser>) {
      emit(AuthFormState(
        status: FormStatus.failure,
        errorMessage: result.failure.message,
      ));
    }
  }
}
