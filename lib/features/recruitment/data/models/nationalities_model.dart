import '../../../../core/resources/constants_manager.dart';

import '../../domain/entities/nationalities_entity.dart';

class NationalitiesResponseModel extends NationalitiesResponseEntity {
  const NationalitiesResponseModel({
    required super.id,
    required super.oldPrice,
    required super.newPrice,
    required super.hasDiscount,
    required super.nationalities,
    required super.name,
    required super.description,
    required super.finalPrice,
    required super.startDate,
    required super.endDate,
    required super.isDiscount,
    required super.isIndefinitely,
    required super.workedBeforeSalary,
    required super.newHousekeeperSalary,
    super.deletedAt,
    required super.requestType,
    required super.temporaryDiscount,
    required super.employmentType,
  });

  factory NationalitiesResponseModel.fromJson(Map<String, dynamic> json) {
    return NationalitiesResponseModel(
      id: json['id'] ?? AppConstants.empty,
      oldPrice: json['old_price'],
      newPrice: json['new_price'],
      hasDiscount: json['has_discount'],
      nationalities: List<String>.from(json['nationallities']),
      name: json['name'] ?? AppConstants.empty,
      description: json['description'] ?? AppConstants.empty,
      finalPrice: json['final_price'] ?? AppConstants.empty,
      startDate: json['start_date'] != null
          ? DateTime.parse(json['start_date'])
          : DateTime.now(),
      endDate: json['end_date'] != null
          ? DateTime.parse(json['end_date'])
          : DateTime.now(),
      isDiscount: json['is_discount'],
      isIndefinitely: json['is_indefinitely'],
      workedBeforeSalary:
          json['worked_before_salary'] ?? AppConstants.emtyDouble,
      newHousekeeperSalary:
          json['new_housekeeper_salary'] ?? AppConstants.emtyDouble,
      deletedAt: json['deleted_at'] != null
          ? DateTime.parse(json['deleted_at'])
          : DateTime.now(),
      requestType: json['request_type'] ?? AppConstants.empty,
      temporaryDiscount: json['temporary_discount'] ?? AppConstants.empty,
      employmentType: json['employment_type'] ?? AppConstants.empty,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "old_price": oldPrice,
        "new_price": newPrice,
        "has_discount": hasDiscount,
        "nationallities": nationalities,
        "name": name,
        "description": description,
        "final_price": finalPrice,
        "start_date": startDate.toIso8601String(),
        "end_date": endDate.toIso8601String(),
        "is_discount": isDiscount,
        "is_indefinitely": isIndefinitely,
        "worked_before_salary": workedBeforeSalary,
        "new_housekeeper_salary": newHousekeeperSalary,
        "deleted_at": deletedAt?.toIso8601String(),
        "request_type": requestType,
        "temporary_discount": temporaryDiscount,
        "employment_type": employmentType,
      };
}
