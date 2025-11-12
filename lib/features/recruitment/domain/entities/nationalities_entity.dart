import 'package:equatable/equatable.dart';

class NationalitiesResponseEntity extends Equatable {
  final String id;
  final double oldPrice;
  final double newPrice;
  final bool hasDiscount;
  final List<String> nationalities;
  final String name;
  final String description;
  final String finalPrice;
  final DateTime startDate;
  final DateTime endDate;
  final bool isDiscount;
  final bool isIndefinitely;
  final double workedBeforeSalary;
  final double newHousekeeperSalary;
  final DateTime? deletedAt;
  final String requestType;
  final String temporaryDiscount;
  final String employmentType;

  const NationalitiesResponseEntity({
    required this.id,
    required this.oldPrice,
    required this.newPrice,
    required this.hasDiscount,
    required this.nationalities,
    required this.name,
    required this.description,
    required this.finalPrice,
    required this.startDate,
    required this.endDate,
    required this.isDiscount,
    required this.isIndefinitely,
    required this.workedBeforeSalary,
    required this.newHousekeeperSalary,
    this.deletedAt,
    required this.requestType,
    required this.temporaryDiscount,
    required this.employmentType,
  });

  @override
  List<Object?> get props => [
        id,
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
        requestType,
        temporaryDiscount,
        employmentType,
      ];
}
