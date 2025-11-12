import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/failure.dart';
import '../entities/regiter_response_entity.dart';

abstract class BasRegisterRepository {
  Future<Either<Failure, RegisterResponseEntity>> postRegister(
      RegisterParameters parameters);
}

class RegisterParameters extends Equatable {
  final String phoneNumber;
  final String password;
  final String fullName;
  final String password2;
  final String dateOfBirth;
  final String nationalID;

  const RegisterParameters(
    this.fullName,
    this.password2,
    this.dateOfBirth,
    this.nationalID,
    this.phoneNumber,
    this.password,
  );

  @override
  List<Object> get props =>
      [phoneNumber, password, fullName, nationalID, dateOfBirth, password2];
}
