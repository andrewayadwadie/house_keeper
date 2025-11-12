import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';

import '../entities/requests_entity.dart';
import '../repositories/base_requests_repository.dart';

class GetRequestsUseCase
    implements BaseUseCase<List<RequestsResponseEntity>, RequestsParameters> {
  final BaseRequestsRepository baseRequestsRepository;

  GetRequestsUseCase(this.baseRequestsRepository);

  @override
  Future<Either<Failure, List<RequestsResponseEntity>>> call(
      RequestsParameters parameters) async {
    return await baseRequestsRepository.getRequestsList(parameters);
  }
}
