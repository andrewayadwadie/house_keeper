import 'package:equatable/equatable.dart';

class RegisterEntity extends Equatable {
  final String phoneNumber;
  final String password;
  final String fullName;
  final String password2;
  final String dateOfBirth;
  final String nationalID;

  const RegisterEntity({
    required this.fullName,
    required this.password2,
    required this.dateOfBirth,
    required this.nationalID,
    required this.phoneNumber,
    required this.password,
  });

  @override
  List<Object?> get props =>
      [phoneNumber, password, fullName, nationalID, dateOfBirth, password2];
}
