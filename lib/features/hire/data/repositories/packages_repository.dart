import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../domain/entities/custom_package_entity.dart';
import '../../domain/repositories/base_packages_repository.dart';
import '../datasources/packages_remote_datasource.dart';

class PackagesRepository implements BasePackagesRepository {
  final BasePackagesRemoteDataSource basePackagesRemoteDataSource;

  PackagesRepository(this.basePackagesRemoteDataSource);
  @override
  Future<Either<Failure, List<CustomPackageEntity>>> getPackages(
      PackageParameters parameters) async {
    return await basePackagesRemoteDataSource.getPackages(parameters);
  }
}
