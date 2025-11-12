import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../entities/hire_response_entity.dart';
import '../repositories/base_add_hire_repository.dart';

class AddHireUseCase
    implements BaseUseCase<HireResponseEntity, AddHireParameters> {
  final BaseHireRepository baseHireRepository;

  AddHireUseCase(this.baseHireRepository);

  @override
  Future<Either<Failure, HireResponseEntity>> call(
      AddHireParameters parameters) async {
    return await baseHireRepository.postHire(parameters);
  }
}
