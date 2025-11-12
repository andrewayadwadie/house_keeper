import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../entities/transfer_response_entity.dart';
import '../repositories/base_add_transfer_repository.dart';

class AddTransferUseCase
    implements BaseUseCase<TransferResponseEntity, AddTransferParameters> {
  final BaseTransferRepository baseTransferRepository;

  AddTransferUseCase(this.baseTransferRepository);

  @override
  Future<Either<Failure, TransferResponseEntity>> call(
      AddTransferParameters parameters) async {
    return await baseTransferRepository.postTransfer(parameters);
  }
}
