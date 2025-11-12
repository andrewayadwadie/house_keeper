import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../domain/entities/requests_entity.dart';
import '../../domain/repositories/base_requests_repository.dart';
import '../datasources/get_requests_remote_datasource.dart';

class RequestsRepository implements BaseRequestsRepository {
  final BaseRequestsRemoteDataSource baseRequestsRemoteDataSource;

  RequestsRepository(this.baseRequestsRemoteDataSource);
  @override
  Future<Either<Failure, List<RequestsResponseEntity>>> getRequestsList(
      RequestsParameters parameters) async {
    return await baseRequestsRemoteDataSource.getHousekeepers(parameters);
  }
}
