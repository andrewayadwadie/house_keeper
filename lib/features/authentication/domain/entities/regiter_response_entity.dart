import 'package:equatable/equatable.dart';

class RegisterResponseEntity extends Equatable {
  final String phoneNumber;

  final String fullName;

  final String dateOfBirth;
  final String nationalID;

  const RegisterResponseEntity({
    required this.fullName,
    required this.dateOfBirth,
    required this.nationalID,
    required this.phoneNumber,
  });

  @override
  List<Object?> get props => [
        phoneNumber,
        fullName,
        nationalID,
        dateOfBirth,
      ];
}
