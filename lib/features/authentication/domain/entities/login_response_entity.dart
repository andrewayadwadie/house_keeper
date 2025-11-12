import 'package:equatable/equatable.dart';

class LoginResponseEntity extends Equatable {
  final String phoneNumber;
  final String refresh;
  final String access;
  final LoginResponseUserInfoEntity userInfo;

  const LoginResponseEntity({
    required this.phoneNumber,
    required this.refresh,
    required this.access,
    required this.userInfo,
  });

  @override
  List<Object?> get props => [phoneNumber, refresh, access, userInfo];
}

class LoginResponseUserInfoEntity extends Equatable {
  final String id;
  final String username;
  final String email;
  final String nationalID;
  final String dateOfBirth;

  const LoginResponseUserInfoEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.nationalID,
    required this.dateOfBirth,
  });

  @override
  List<Object?> get props => [id, username, email, nationalID, dateOfBirth];
}
