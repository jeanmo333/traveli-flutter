class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }
}

class LoginResponse {
  final String token;
  final User user;
  final bool isPlanExpired;
  final String message;

  LoginResponse({
    required this.token,
    required this.user,
    required this.isPlanExpired,
    required this.message,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'] ?? '',
      user: User.fromJson(json['user'] ?? {}),
      isPlanExpired: json['isPlanExpired'] ?? false,
      message: json['message'] ?? '',
    );
  }
}

class User {
  final String id;
  final String firstname;
  final String lastname;
  final String email;
  final int points;
  final bool isActive;
  final String avatar;
  final String language;
  final String paypalTransactionId;
  final String plan;
  final bool hasPaid;
  final String planExpirationDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String customUserId;
  final String provider;

  User({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.points,
    required this.isActive,
    required this.avatar,
    required this.language,
    required this.paypalTransactionId,
    required this.plan,
    required this.hasPaid,
    required this.planExpirationDate,
    required this.createdAt,
    required this.updatedAt,
    required this.customUserId,
    required this.provider,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? '',
      firstname: json['firstname'] ?? '',
      lastname: json['lastname'] ?? '',
      email: json['email'] ?? '',
      points: json['points'] ?? 0,
      isActive: json['isActive'] ?? false,
      avatar: json['avatar'] ?? '',
      language: json['language'] ?? 'es',
      paypalTransactionId: json['paypalTransactionId'] ?? '',
      plan: json['plan'] ?? 'basic',
      hasPaid: json['hasPaid'] ?? false,
      planExpirationDate: json['planExpirationDate'] ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
      customUserId: json['customUserId'] ?? '',
      provider: json['provider'] ?? 'local',
    );
  }
}
