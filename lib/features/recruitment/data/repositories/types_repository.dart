import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../datasources/employment_type_remote_datasource.dart';

import '../../domain/entities/types_entity.dart';

import '../../domain/repositories/base_types_repository.dart';

class EmploymentTypeRepository implements BaseEmploymentTypeRepository {
  final BaseEmploymentTypesRemoteDataSource baseEmploymentTypesRemoteDataSource;

  EmploymentTypeRepository(this.baseEmploymentTypesRemoteDataSource);
  @override
  Future<Either<Failure, List<EmploymentTypesEntity>>>
      getEmploymentTypes() async {
    return await baseEmploymentTypesRemoteDataSource.getTypes();
  }
}
