import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../entities/types_entity.dart';
import '../repositories/base_types_repository.dart';

class GetEmploymentTypesUseCase
    implements BaseUseCase<List<EmploymentTypesEntity>, NoParameters> {
  final BaseEmploymentTypeRepository baseEmploymentTypeRepository;

  GetEmploymentTypesUseCase(this.baseEmploymentTypeRepository);

  @override
  Future<Either<Failure, List<EmploymentTypesEntity>>> call(
      NoParameters parameters) async {
    return await baseEmploymentTypeRepository.getEmploymentTypes();
  }
}
