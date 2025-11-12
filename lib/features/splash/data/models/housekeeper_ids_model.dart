import '../../../../core/resources/constants_manager.dart';

import '../../domain/entities/housekeeper_ids_entity.dart';

class HousekeeperIdsModel extends HousekeeperIdsEntity {
  const HousekeeperIdsModel({
    required super.id,
  });
  factory HousekeeperIdsModel.fromJson(Map<String, dynamic> json) {
    return HousekeeperIdsModel(
      id: json['id'],
    );
  }
  Map<String, dynamic> toJson() => {
        "id": id,
      };
}

class ServicedsModel extends SerrviceEntity {
  const ServicedsModel({
    required super.id,
    required super.name,
  });
  factory ServicedsModel.fromJson(Map<String, dynamic> json) {
    return ServicedsModel(
      id: json['id'] ?? AppConstants.empty,
      name: json['name'] ?? AppConstants.empty,
    );
  }
  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}
