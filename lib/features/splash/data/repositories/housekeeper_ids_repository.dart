import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../domain/entities/housekeeper_ids_entity.dart';
import '../../domain/repositories/base_housekeeper_ids_repository.dart';
import '../datasources/housekeeper_ids_remote_datasource.dart';

class HousekeeperIdsRepository implements BasHousekeeperIdsRepository {
  final BaseHousekeeperIdsRemoteDataSource baseHousekeeperIdsRemoteDataSource;

  HousekeeperIdsRepository(this.baseHousekeeperIdsRemoteDataSource);
  @override
  Future<Either<Failure, String>> getHousekeeperIds() async {
    return await baseHousekeeperIdsRemoteDataSource.getHousekeeperIds();
  }

  @override
  Future<Either<Failure, List<SerrviceEntity>>> getServices() async {
    return await baseHousekeeperIdsRemoteDataSource.getServiceIds();
  }
}
