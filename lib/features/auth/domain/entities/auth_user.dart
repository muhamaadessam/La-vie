class AuthUser {
  const AuthUser({
    required this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.imageUrl,
  });

  final String id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? imageUrl;
}
