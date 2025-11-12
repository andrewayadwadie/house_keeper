part of 'splash_bloc.dart';

class SplashState extends Equatable {
  const SplashState({
    this.ids = "",
    this.idsState = RequestState.loading,
    this.idsMessage = "",
    this.services,
    this.serviceStat = RequestState.loading,
    this.serviceMessage = "",
  });
  final String ids;
  final RequestState idsState;
  final String idsMessage;

  final List<SerrviceEntity>? services;
  final RequestState serviceStat;
  final String serviceMessage;

  SplashState copyWith({
    String? ids,
    RequestState? idsState,
    String? idsMessage,
    final List<SerrviceEntity>? services,
    final RequestState? serviceStat,
    final String? serviceMessage,
  }) {
    return SplashState(
      ids: ids ?? this.ids,
      idsState: idsState ?? this.idsState,
      idsMessage: idsMessage ?? this.idsMessage,
      services: services ?? this.services,
      serviceMessage: serviceMessage ?? this.serviceMessage,
      serviceStat: serviceStat ?? this.serviceStat,
    );
  }

  @override
  List<Object> get props =>
      [ids, idsState, idsMessage, serviceMessage, serviceStat];
}
