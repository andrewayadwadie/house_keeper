import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';

import '../entities/housekeeper_ids_entity.dart';
import '../repositories/base_housekeeper_ids_repository.dart';

class GetSerrvicesUseCase
    implements BaseUseCase<List<SerrviceEntity>, NoParameters> {
  final BasHousekeeperIdsRepository basHousekeeperIdsRepository;

  GetSerrvicesUseCase(this.basHousekeeperIdsRepository);

  @override
  Future<Either<Failure, List<SerrviceEntity>>> call(
      NoParameters parameters) async {
    return await basHousekeeperIdsRepository.getServices();
  }
}
