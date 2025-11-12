part of 'orders_bloc.dart';

abstract class OrdersEvent extends Equatable {
  const OrdersEvent();

  @override
  List<Object> get props => [];
}

class GetRequestsEvent extends OrdersEvent {
  final String userId;

  const GetRequestsEvent(this.userId);
}
