import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../entities/nationalities_entity.dart';

import '../../../../core/network/failure.dart';

abstract class BaseNationalitiesRepository {
  Future<Either<Failure, List<NationalitiesResponseEntity>>> getNationalities(
      NationalitiesParameters parameters);
}

class NationalitiesParameters extends Equatable {
  final String requestTypeId;

  const NationalitiesParameters(
    this.requestTypeId,
  );

  @override
  List<Object> get props => [
        requestTypeId,
      ];
}
