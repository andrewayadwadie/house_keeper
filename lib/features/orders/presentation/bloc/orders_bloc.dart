import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/resources/constants_manager.dart';
import '../../../../core/utils/enums.dart';
import '../../domain/entities/requests_entity.dart';
import '../../domain/repositories/base_requests_repository.dart';
import '../../domain/usecases/get_requests_usecase.dart';

part 'orders_event.dart';
part 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final GetRequestsUseCase getRequestsUseCase;
  OrdersBloc(this.getRequestsUseCase) : super(const OrdersState()) {
    on<GetRequestsEvent>(_getRequestsEvent);
  }

  FutureOr<void> _getRequestsEvent(
      GetRequestsEvent event, Emitter<OrdersState> emit) async {
    final result = await getRequestsUseCase(RequestsParameters(event.userId));
    result.fold(
      (l) => emit(state.copyWith(
          requestsState: RequestState.error, requestsMessage: l.message)),
      (r) => emit(
        state.copyWith(
          requests: r,
          requestsState: RequestState.loaded,
        ),
      ),
    );
  }
}
