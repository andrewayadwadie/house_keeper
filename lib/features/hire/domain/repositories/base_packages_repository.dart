import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/failure.dart';
import '../entities/custom_package_entity.dart';

abstract class BasePackagesRepository {
  Future<Either<Failure, List<CustomPackageEntity>>> getPackages(
      PackageParameters parameters);
}

class PackageParameters extends Equatable {
  final String requestType;

  const PackageParameters({
    required this.requestType,
  });

  @override
  List<Object?> get props => [
        requestType,
      ];
}
