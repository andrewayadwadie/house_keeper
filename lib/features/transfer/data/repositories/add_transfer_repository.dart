import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../domain/entities/transfer_response_entity.dart';
import '../../domain/repositories/base_add_transfer_repository.dart';
import '../datasources/add_transfer_remote_datasource.dart';

class TransferRepository implements BaseTransferRepository {
  final BaseTransferemoteDataSource baseTransferDataSource;

  TransferRepository(this.baseTransferDataSource);
  @override
  Future<Either<Failure, TransferResponseEntity>> postTransfer(
      AddTransferParameters parameters) async {
    return await baseTransferDataSource.postTransfer(parameters);
  }
}
