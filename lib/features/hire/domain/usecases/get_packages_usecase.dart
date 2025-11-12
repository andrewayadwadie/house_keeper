import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../entities/custom_package_entity.dart';
import '../repositories/base_packages_repository.dart';

class GetPackagesUseCase
    implements BaseUseCase<List<CustomPackageEntity>, PackageParameters> {
  final BasePackagesRepository basePackagesRepository;

  GetPackagesUseCase(this.basePackagesRepository);

  @override
  Future<Either<Failure, List<CustomPackageEntity>>> call(
      PackageParameters parameters) async {
    return await basePackagesRepository.getPackages(parameters);
  }
}
