import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../entities/login_response_entity.dart';
import '../repositories/base_login_repository.dart';

class PostLoginUseCase
    extends BaseUseCase<LoginResponseEntity, LoginParameters> {
  final BasLoginRepository basLoginRepository;

  PostLoginUseCase(this.basLoginRepository);

  @override
  Future<Either<Failure, LoginResponseEntity>> call(
      LoginParameters parameters) async {
    return await basLoginRepository.postLogin(parameters);
  }
}
