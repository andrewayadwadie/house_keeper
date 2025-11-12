import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../datasources/housekeepers_remote_datasource.dart';

import '../../domain/entities/housekeepers_entity.dart';

import '../../domain/repositories/base_housekeepers_repository.dart';

class HouseKeepersRepository implements BaseHouseKeepersRepository {
  final BaseHousekeepersRemoteDataSource baseHousekeepersRemoteDataSource;

  HouseKeepersRepository(this.baseHousekeepersRemoteDataSource);
  @override
  Future<Either<Failure, List<HouseKeepersResponse>>> gethousekeepersList(
      HousekeeprersParameters parameters) async {
    return await baseHousekeepersRemoteDataSource.getHousekeepers(parameters);
  }
}
