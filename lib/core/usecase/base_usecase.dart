import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../network/failure.dart';

abstract class BaseUseCase<T, Parameters> {
  //! Callable method => it will run when use object of class
  Future<Either<Failure, T>> call(Parameters parameters);
}

class NoParameters extends Equatable {
  @override
  List<Object?> get props => [];
}
