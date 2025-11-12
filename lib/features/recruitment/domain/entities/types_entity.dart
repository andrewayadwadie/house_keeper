import 'package:equatable/equatable.dart';

class EmploymentTypesEntity extends Equatable {
  final String id;
  final String name;

  const EmploymentTypesEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}
