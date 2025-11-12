import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';

import '../repositories/base_housekeeper_ids_repository.dart';

class GetHousekeeperIdsUseCase implements BaseUseCase<String, NoParameters> {
  final BasHousekeeperIdsRepository basHousekeeperIdsRepository;

  GetHousekeeperIdsUseCase(this.basHousekeeperIdsRepository);

  @override
  Future<Either<Failure, String>> call(NoParameters parameters) async {
    return await basHousekeeperIdsRepository.getHousekeeperIds();
  }
}
