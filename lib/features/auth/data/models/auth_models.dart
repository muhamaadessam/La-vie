import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_user.dart';

/// JSON representation of a user. Sign-in returns `userId`, sign-up returns `id`.
class AuthUserModel {
  const AuthUserModel({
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

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    final id = json['userId'] ?? json['id'];
    if (id == null) {
      throw const FormatException('User id missing in response');
    }
    return AuthUserModel(
      id: id.toString(),
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  AuthUser toEntity() {
    return AuthUser(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      imageUrl: imageUrl,
    );
  }
}

/// JSON representation of the sign-in response: `{ data: { user, accessToken, refreshToken } }`.
class AuthSessionModel {
  const AuthSessionModel({
    required this.accessToken,
    required this.refreshToken,
    this.user,
  });

  final String accessToken;
  final String refreshToken;
  final AuthUserModel? user;

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    if (data is! Map<String, dynamic>) {
      throw const FormatException('Missing "data" in sign-in response');
    }
    final accessToken = data['accessToken'];
    final refreshToken = data['refreshToken'];
    if (accessToken is! String || refreshToken is! String) {
      throw const FormatException('Missing tokens in sign-in response');
    }
    final user = data['user'];
    return AuthSessionModel(
      accessToken: accessToken,
      refreshToken: refreshToken,
      user: user is Map<String, dynamic> ? AuthUserModel.fromJson(user) : null,
    );
  }

  AuthSession toEntity() {
    return AuthSession(
      accessToken: accessToken,
      refreshToken: refreshToken,
      user: user?.toEntity(),
    );
  }
}
