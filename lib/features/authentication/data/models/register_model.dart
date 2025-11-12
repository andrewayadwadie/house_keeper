import '../../domain/entities/register_entity.dart';

class RegisterModel extends RegisterEntity {
  const RegisterModel({
    required super.phoneNumber,
    required super.password,
    required super.fullName,
    required super.dateOfBirth,
    required super.nationalID,
    required super.password2,
  });
  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      phoneNumber: json['phone_number'] ?? "",
      password: json['password'] ?? "",
      fullName: json['fullName'] ?? "",
      dateOfBirth: json['dateOfBirth'] ?? "",
      nationalID: json['nationalID'] ?? "",
      password2: json['password2'] ?? "",
    );
  }
  Map<String, dynamic> toJson() => {
        'phone_number': phoneNumber,
        'password': password,
        'fullName': fullName,
        'dateOfBirth': dateOfBirth,
        'nationalID': nationalID,
        'password2': password2,
      };
}
