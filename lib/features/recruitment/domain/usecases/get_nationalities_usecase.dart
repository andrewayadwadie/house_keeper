import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../entities/nationalities_entity.dart';
import '../repositories/base_nationalities_repositorry.dart';

class GetNationalitiesUseCase
    implements
        BaseUseCase<List<NationalitiesResponseEntity>,
            NationalitiesParameters> {
  final BaseNationalitiesRepository baseNationalitiesRepository;

  GetNationalitiesUseCase(this.baseNationalitiesRepository);

  @override
  Future<Either<Failure, List<NationalitiesResponseEntity>>> call(
      NationalitiesParameters parameters) async {
    return await baseNationalitiesRepository.getNationalities(parameters);
  }
}
