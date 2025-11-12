import 'package:dartz/dartz.dart';

import '../../../../core/network/failure.dart';
import '../../domain/repositories/base_add_recruitment_repository.dart';

import '../datasources/add_recruitment_remote_datasource.dart';

class RecruitmentRepository implements BaseRecruitmentRepository {
  final BaseRecuirtmentemoteDataSource baseRecuirtmentemoteDataSource;

  RecruitmentRepository(this.baseRecuirtmentemoteDataSource);
  @override
  Future<Either<Failure, String>> postRecruitment(
      AddRecruitmentParameters parameters) async {
    return await baseRecuirtmentemoteDataSource.postRecruitment(parameters);
  }
}
