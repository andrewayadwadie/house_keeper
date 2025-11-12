import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';

import '../../domain/entities/nationalities_entity.dart';

import '../../domain/repositories/base_nationalities_repositorry.dart';
import '../datasources/nationalities_rermote_datasource.dart';

class NationalitiesRepository implements BaseNationalitiesRepository {
  final BaseNationalitiesRemoteDataSource baseNationalitiesRemoteDataSource;

  NationalitiesRepository(this.baseNationalitiesRemoteDataSource);
  @override
  Future<Either<Failure, List<NationalitiesResponseEntity>>> getNationalities(
      NationalitiesParameters parameters) async {
    return await baseNationalitiesRemoteDataSource.getNationalities(parameters);
  }
}
