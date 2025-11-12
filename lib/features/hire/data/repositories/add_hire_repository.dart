import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';

import '../../domain/entities/hire_response_entity.dart';
import '../../domain/repositories/base_add_hire_repository.dart';
import '../datasources/add_hire_remote_datasource.dart';

class HireRepository implements BaseHireRepository {
  final BaseHireemoteDataSource baseHireDataSource;

  HireRepository(this.baseHireDataSource);
  @override
  Future<Either<Failure, HireResponseEntity>> postHire(
      AddHireParameters parameters) async {
    return await baseHireDataSource.postHire(parameters);
  }
}
