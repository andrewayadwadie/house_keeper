import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../entities/types_entity.dart';

abstract class BaseEmploymentTypeRepository {
  Future<Either<Failure, List<EmploymentTypesEntity>>> getEmploymentTypes();
}
