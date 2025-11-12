part of 'orders_bloc.dart';

class OrdersState extends Equatable {
  final List<RequestsResponseEntity>? requests;
  final RequestState requestsState;
  final String requestsMessage;

  const OrdersState({
    this.requests,
    this.requestsState = RequestState.loading,
    this.requestsMessage = AppConstants.empty,
  });

  OrdersState copyWith({
    List<RequestsResponseEntity>? requests,
    RequestState? requestsState,
    String? requestsMessage,
  }) {
    return OrdersState(
      requests: requests ?? this.requests,
      requestsState: requestsState ?? this.requestsState,
      requestsMessage: requestsMessage ?? this.requestsMessage,
    );
  }

  @override
  List<Object> get props => [
        requestsMessage,
        requestsState,
      ];
}
