import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/network/failure.dart';
import '../entities/requests_entity.dart';

abstract class BaseRequestsRepository {
  Future<Either<Failure, List<RequestsResponseEntity>>> getRequestsList(
      RequestsParameters parameters);
}

class RequestsParameters extends Equatable {
  final String userId;

  const RequestsParameters(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}
