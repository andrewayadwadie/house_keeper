import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase/base_usecase.dart';
import '../../../../core/utils/enums.dart';

import '../../domain/entities/housekeeper_ids_entity.dart';
import '../../domain/usecases/get_housekeeper_ids.dart';
import '../../domain/usecases/get_service_ids.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final GetHousekeeperIdsUseCase getHousekeeperIdsUseCase;
  final GetSerrvicesUseCase getSerrvicesUseCase;
  SplashBloc(this.getHousekeeperIdsUseCase, this.getSerrvicesUseCase)
      : super(const SplashState()) {
    on<GetHouseKeeperIdsEvent>(_getIds);
    on<GetServiceIdsEvent>(_getServiceIdsEvent);
  }
  FutureOr<void> _getIds(
      GetHouseKeeperIdsEvent event, Emitter<SplashState> emit) async {
    final result = await getHousekeeperIdsUseCase(NoParameters());
    result.fold(
      (l) => emit(
          state.copyWith(idsState: RequestState.error, idsMessage: l.message)),
      (r) => emit(
        state.copyWith(
          ids: r,
          idsState: RequestState.loaded,
        ),
      ),
    );
  }

  FutureOr<void> _getServiceIdsEvent(
      GetServiceIdsEvent event, Emitter<SplashState> emit) async {
    final result = await getSerrvicesUseCase(NoParameters());
    result.fold(
      (l) => emit(state.copyWith(
          serviceStat: RequestState.error, serviceMessage: l.message)),
      (r) => emit(
        state.copyWith(
          services: r,
          serviceStat: RequestState.loaded,
        ),
      ),
    );
  }
}
