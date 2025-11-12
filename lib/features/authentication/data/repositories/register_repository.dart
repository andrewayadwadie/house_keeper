import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../domain/entities/regiter_response_entity.dart';
import '../../domain/repositories/base_register_repository.dart';
import '../datasources/register_remote_datasource.dart';

class RegisterRepository implements BasRegisterRepository {
  final BaseRegisterRemoteDataSource baseRegisterRemoteDataSource;

  RegisterRepository(this.baseRegisterRemoteDataSource);
  @override
  Future<Either<Failure, RegisterResponseEntity>> postRegister(
      RegisterParameters parameters) async {
    return await baseRegisterRemoteDataSource.postRegister(parameters);
  }
}
