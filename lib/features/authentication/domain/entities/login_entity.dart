import 'package:equatable/equatable.dart';

class LoginEntity extends Equatable {
  final String phoneNumber;
  final String password;

  const LoginEntity({
    required this.phoneNumber,
    required this.password,
  });

  @override
  List<Object?> get props => [phoneNumber, password];
}
