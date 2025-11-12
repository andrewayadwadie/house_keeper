import '../../domain/entities/regiter_response_entity.dart';

class RegisterResponseModel extends RegisterResponseEntity {
  const RegisterResponseModel({
    required super.phoneNumber,
    required super.fullName,
    required super.dateOfBirth,
    required super.nationalID,
  });
  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    return RegisterResponseModel(
      phoneNumber: json['phone_number'] ?? "",
      fullName: json['fullName'] ?? "",
      dateOfBirth: json['dateOfBirth'] ?? "",
      nationalID: json['nationalID'] ?? "",
    );
  }
  Map<String, dynamic> toJson() => {
        'phone_number': phoneNumber,
        'fullName': fullName,
        'dateOfBirth': dateOfBirth,
        'nationalID': nationalID,
      };
}
