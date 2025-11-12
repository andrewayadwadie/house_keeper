import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/failure.dart';
import '../entities/login_response_entity.dart';

abstract class BasLoginRepository {
  Future<Either<Failure, LoginResponseEntity>> postLogin(
      LoginParameters parameters);
}

class LoginParameters extends Equatable {
  final String phoneNumber;
  final String password;

  const LoginParameters(
    this.phoneNumber,
    this.password,
  );

  @override
  List<Object> get props => [
        phoneNumber,
        password,
      ];
}
