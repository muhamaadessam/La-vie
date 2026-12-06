enum FormStatus { initial, loading, success, failure }

/// State shared by the sign-in and sign-up forms.
class AuthFormState {
  const AuthFormState({
    this.status = FormStatus.initial,
    this.errorMessage,
  });

  final FormStatus status;
  final String? errorMessage;

  bool get isLoading => status == FormStatus.loading;
}
