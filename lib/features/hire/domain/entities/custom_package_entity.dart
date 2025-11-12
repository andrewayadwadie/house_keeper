import 'package:equatable/equatable.dart';

// Entity for EmploymentType
class EmploymentTypeEntity extends Equatable {
  final String id;
  final String name;

  const EmploymentTypeEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

// Entity for RequestType
class RequestTypeEntity extends Equatable {
  final String id;
  final String name;

  const RequestTypeEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

// Entity for NationalitiesType
class NationalitiesTypeEntity extends Equatable {
  final String id;
  final String nationality;

  const NationalitiesTypeEntity({
    required this.id,
    required this.nationality,
  });

  @override
  List<Object?> get props => [id, nationality];
}

// Entity for CustomPackage
class CustomPackageEntity extends Equatable {
  final String id;
  final EmploymentTypeEntity employmentType;
  final RequestTypeEntity requestType;
  final List<NationalitiesTypeEntity> nationalitiesTypes;
  final double oldPrice;
  final double newPrice;
  final bool hasDiscount;
  final List<String> nationalities;
  final String name;
  final String description;
  final String finalPrice;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isDiscount;
  final bool isIndefinitely;
  final double workedBeforeSalary;
  final double newHousekeeperSalary;
  final DateTime? deletedAt;
  final String temporaryDiscount;

  const CustomPackageEntity({
    required this.id,
    required this.employmentType,
    required this.requestType,
    required this.nationalitiesTypes,
    required this.oldPrice,
    required this.newPrice,
    required this.hasDiscount,
    required this.nationalities,
    required this.name,
    required this.description,
    required this.finalPrice,
    required this.startDate,
    this.endDate,
    required this.isDiscount,
    required this.isIndefinitely,
    required this.workedBeforeSalary,
    required this.newHousekeeperSalary,
    this.deletedAt,
    required this.temporaryDiscount,
  });

  @override
  List<Object?> get props => [
        id,
        employmentType,
        requestType,
        nationalitiesTypes,
        oldPrice,
        newPrice,
        hasDiscount,
        nationalities,
        name,
        description,
        finalPrice,
        startDate,
        endDate,
        isDiscount,
        isIndefinitely,
        workedBeforeSalary,
        newHousekeeperSalary,
        deletedAt,
        temporaryDiscount,
      ];
}
