import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';

import '../../domain/entities/login_response_entity.dart';

import '../../domain/repositories/base_login_repository.dart';
import '../datasources/loogin_remote_datasource.dart';

class LoginRepository implements BasLoginRepository {
  final BaseLoginRemoteDataSource baseLoginRemoteDataSource;

  LoginRepository(this.baseLoginRemoteDataSource);
  @override
  Future<Either<Failure, LoginResponseEntity>> postLogin(
      LoginParameters parameters) async {
    return await baseLoginRemoteDataSource.postLogin(parameters);
  }
}
