import '../../domain/entities/types_entity.dart';

class EmploymentTypesModel extends EmploymentTypesEntity {
  const EmploymentTypesModel({
    required super.id,
    required super.name,
  });
  factory EmploymentTypesModel.fromJson(Map<String, dynamic> json) {
    return EmploymentTypesModel(
      id: json['id'],
      name: json['name'],
    );
  }
  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}
