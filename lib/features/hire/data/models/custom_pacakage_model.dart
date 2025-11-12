import '../../domain/entities/custom_package_entity.dart';

// Model for EmploymentType
class EmploymentTypeModel extends EmploymentTypeEntity {
  const EmploymentTypeModel({
    required super.id,
    required super.name,
  });

  factory EmploymentTypeModel.fromJson(Map<String, dynamic> json) {
    return EmploymentTypeModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}

// Model for RequestType
class RequestTypeModel extends RequestTypeEntity {
  const RequestTypeModel({
    required super.id,
    required super.name,
  });

  factory RequestTypeModel.fromJson(Map<String, dynamic> json) {
    return RequestTypeModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}

// Model for NationalitiesType
class NationalitiesTypeModel extends NationalitiesTypeEntity {
  const NationalitiesTypeModel({
    required super.id,
    required super.nationality,
  });

  factory NationalitiesTypeModel.fromJson(Map<String, dynamic> json) {
    return NationalitiesTypeModel(
      id: json['id'] ?? '',
      nationality: json['Nationality'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'Nationality': nationality,
      };
}

// Model for CustomPackage
class CustomPackageModel extends CustomPackageEntity {
  const CustomPackageModel({
    required super.id,
    required super.employmentType,
    required super.requestType,
    required super.nationalitiesTypes,
    required super.oldPrice,
    required super.newPrice,
    required super.hasDiscount,
    required super.nationalities,
    required super.name,
    required super.description,
    required super.finalPrice,
    required super.startDate,
    super.endDate,
    required super.isDiscount,
    required super.isIndefinitely,
    required super.workedBeforeSalary,
    required super.newHousekeeperSalary,
    super.deletedAt,
    required super.temporaryDiscount,
  });

  factory CustomPackageModel.fromJson(Map<String, dynamic> json) {
    return CustomPackageModel(
      id: json['id'] ?? '',
      employmentType:
          EmploymentTypeModel.fromJson(json['employment_type'] ?? {}),
      requestType: RequestTypeModel.fromJson(json['request_type'] ?? {}),
      nationalitiesTypes: (json['nationalities_types'] as List?)
              ?.map((e) => NationalitiesTypeModel.fromJson(e))
              .toList() ??
          [],
      oldPrice: (json['old_price'] ?? 0.0).toDouble(),
      newPrice: (json['new_price'] ?? 0.0).toDouble(),
      hasDiscount: json['has_discount'] ?? false,
      nationalities: List<String>.from(json['nationallities'] ?? []),
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      finalPrice: json['final_price'] ?? '',
      startDate: DateTime.parse(
          json['start_date'] ?? DateTime.now().toIso8601String()),
      endDate:
          json['end_date'] != null ? DateTime.parse(json['end_date']) : null,
      isDiscount: json['is_discount'] ?? false,
      isIndefinitely: json['is_indefinitely'] ?? false,
      workedBeforeSalary: (json['worked_before_salary'] ?? 0.0).toDouble(),
      newHousekeeperSalary: (json['new_housekeeper_salary'] ?? 0.0).toDouble(),
      deletedAt: json['deleted_at'] != null
          ? DateTime.parse(json['deleted_at'])
          : null,
      temporaryDiscount: json['temporary_discount'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'employment_type': (employmentType as EmploymentTypeModel).toJson(),
        'request_type': (requestType as RequestTypeModel).toJson(),
        'nationalities_types': nationalitiesTypes
            .map((e) => (e as NationalitiesTypeModel).toJson())
            .toList(),
        'old_price': oldPrice,
        'new_price': newPrice,
        'has_discount': hasDiscount,
        'nationallities': nationalities,
        'name': name,
        'description': description,
        'final_price': finalPrice,
        'start_date': startDate.toIso8601String(),
        'end_date': endDate?.toIso8601String(),
        'is_discount': isDiscount,
        'is_indefinitely': isIndefinitely,
        'worked_before_salary': workedBeforeSalary,
        'new_housekeeper_salary': newHousekeeperSalary,
        'deleted_at': deletedAt?.toIso8601String(),
        'temporary_discount': temporaryDiscount,
      };
}
