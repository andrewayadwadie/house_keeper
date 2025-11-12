import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../repositories/base_add_recruitment_repository.dart';

class AddRecruitmentUseCase
    implements BaseUseCase<String, AddRecruitmentParameters> {
  final BaseRecruitmentRepository baseRecruitmentRepository;

  AddRecruitmentUseCase(this.baseRecruitmentRepository);

  @override
  Future<Either<Failure, String>> call(
      AddRecruitmentParameters parameters) async {
    return await baseRecruitmentRepository.postRecruitment(parameters);
  }
}
