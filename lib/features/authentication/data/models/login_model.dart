import '../../domain/entities/login_entity.dart';

class LoginModel extends LoginEntity {
  const LoginModel({
    required super.phoneNumber,
    required super.password,
  });
  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      phoneNumber: json['phone_number'],
      password: json['password'],
    );
  }
  Map<String, dynamic> toJson() => {
        "phone_number": phoneNumber,
        "password": password,
      };
}
