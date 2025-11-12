import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../entities/housekeeper_ids_entity.dart';

abstract class BasHousekeeperIdsRepository {
  Future<Either<Failure, String>> getHousekeeperIds();
  Future<Either<Failure, List<SerrviceEntity>>> getServices();
}
