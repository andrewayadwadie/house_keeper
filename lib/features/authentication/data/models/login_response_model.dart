import '../../domain/entities/login_response_entity.dart';

class LoginResponseModel extends LoginResponseEntity {
  const LoginResponseModel({
    required super.phoneNumber,
    required super.refresh,
    required super.access,
    required super.userInfo,
  });
  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      phoneNumber: json['phone_number'],
      refresh: json['refresh'],
      access: json['access'],
      userInfo: LoginResponseUserInfoModel.fromJson(json['user_info']),
    );
  }
  Map<String, dynamic> toJson() => {
        "phone_number": phoneNumber,
        "refresh": refresh,
        "access": access,
        "user_info": userInfo
      };
}

class LoginResponseUserInfoModel extends LoginResponseUserInfoEntity {
  const LoginResponseUserInfoModel({
    required super.id,
    required super.username,
    required super.email,
    required super.dateOfBirth,
    required super.nationalID,
  });
  factory LoginResponseUserInfoModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseUserInfoModel(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      dateOfBirth: json['dateOfBirth'],
      nationalID: json['nationalID'],
    );
  }
  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "email": email,
        "dateOfBirth": dateOfBirth,
        "nationalID": nationalID,
      };
}
