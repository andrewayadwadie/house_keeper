import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/housekeepers_entity.dart';

import '../../../../core/network/failure.dart';

abstract class BaseHouseKeepersRepository {
  Future<Either<Failure, List<HouseKeepersResponse>>> gethousekeepersList(
      HousekeeprersParameters parameters);
}

class HousekeeprersParameters extends Equatable {
  final String employmentTypeId;
  final String nationalityId;
  final String serviceId;

  const HousekeeprersParameters(
    this.employmentTypeId,
    this.nationalityId,
    this.serviceId,
  );

  @override
  List<Object> get props => [employmentTypeId, nationalityId, serviceId];
}
