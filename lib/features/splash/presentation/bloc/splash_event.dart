part of 'splash_bloc.dart';

abstract class SplashEvent extends Equatable {
  const SplashEvent();

  @override
  List<Object> get props => [];
}

class GetHouseKeeperIdsEvent extends SplashEvent {
  const GetHouseKeeperIdsEvent();
}

class GetServiceIdsEvent extends SplashEvent {
  const GetServiceIdsEvent();
}
