import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/failure.dart';
import '../entities/hire_response_entity.dart';

abstract class BaseHireRepository {
  Future<Either<Failure, HireResponseEntity>> postHire(
      AddHireParameters parameters);
}

class AddHireParameters extends Equatable {
  final String requesterContact;
  final int duration;
  final bool testMode;
  final String requestDate;
  final String requesterFirstName;
  final String requesterLastName;
  final String requesterCity;

  final String housekeeper;
  final String requestType;

  const AddHireParameters({
    required this.requesterContact,
    required this.duration,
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
        duration,
        requestDate,
        requesterFirstName,
        requesterLastName,
        requesterCity,
        housekeeper,
        requestType,
        testMode
      ];
}
