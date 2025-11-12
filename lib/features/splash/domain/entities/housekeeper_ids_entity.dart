import 'package:equatable/equatable.dart';

class HousekeeperIdsEntity extends Equatable {
  final int id;

  const HousekeeperIdsEntity({
    required this.id,
  });

  @override
  List<Object?> get props => [id];
}

class SerrviceEntity extends Equatable {
  final String id;
  final String name;

  const SerrviceEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}
