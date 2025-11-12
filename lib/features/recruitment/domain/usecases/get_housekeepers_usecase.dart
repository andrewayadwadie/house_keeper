import 'package:dartz/dartz.dart';
import '../entities/housekeepers_entity.dart';
import '../repositories/base_housekeepers_repository.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';

class GetHousekeepersUseCase
    implements
        BaseUseCase<List<HouseKeepersResponse>, HousekeeprersParameters> {
  final BaseHouseKeepersRepository baseHouseKeepersRepository;

  GetHousekeepersUseCase(this.baseHouseKeepersRepository);

  @override
  Future<Either<Failure, List<HouseKeepersResponse>>> call(
      HousekeeprersParameters parameters) async {
    return await baseHouseKeepersRepository.gethousekeepersList(parameters);
  }
}
