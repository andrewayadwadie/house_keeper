import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../entities/regiter_response_entity.dart';
import '../repositories/base_register_repository.dart';

class PostRegisterUseCase
    extends BaseUseCase<RegisterResponseEntity, RegisterParameters> {
  final BasRegisterRepository basRegisterRepository;

  PostRegisterUseCase(this.basRegisterRepository);

  @override
  Future<Either<Failure, RegisterResponseEntity>> call(
      RegisterParameters parameters) async {
    return await basRegisterRepository.postRegister(parameters);
  }
}
