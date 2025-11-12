import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/failure.dart';
import '../entities/transfer_response_entity.dart';

abstract class BaseTransferRepository {
  Future<Either<Failure, TransferResponseEntity>> postTransfer(
      AddTransferParameters parameters);
}

class AddTransferParameters extends Equatable {
  final String requesterContact;

  final bool testMode;
  final String requestDate;
  final String requesterFirstName;
  final String requesterLastName;
  final String requesterCity;

  final String housekeeper;
  final String requestType;

  const AddTransferParameters({
    required this.requesterContact,
    required this.requestDate,
    required this.requesterFirstName,
    required this.requesterLastName,
    required this.requesterCity,
    required this.housekeeper,
    required this.requestType,
    required this.testMode,
  });

  @override
  List<Object?> get props => [
        requesterContact,
        requestDate,
        requesterFirstName,
        requesterLastName,
        requesterCity,
        housekeeper,
        requestType,
        testMode
      ];
}
