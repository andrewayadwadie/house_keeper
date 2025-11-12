import 'package:equatable/equatable.dart';

class ReligionEntity extends Equatable {
  final String id;
  final String name;

  const ReligionEntity({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class EmploymentTypeEntity extends Equatable {
  final String id;
  final String name;

  const EmploymentTypeEntity({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class NationalityEntity extends Equatable {
  final String id;
  final String nationality;

  const NationalityEntity({required this.id, required this.nationality});

  @override
  List<Object?> get props => [id, nationality];
}

class RequestTypeEntity extends Equatable {
  final String id;
  final String name;

  const RequestTypeEntity({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}

class LanguagesSpokenEntity extends Equatable {
  final String language;

  const LanguagesSpokenEntity({required this.language});

  @override
  List<Object?> get props => [language];
}

class HouseKeepersResponse extends Equatable {
  final String id;
  final ReligionEntity religion;
  final EmploymentTypeEntity employmentType;
  final NationalityEntity nationality;
  final double salary;
  final List<RequestTypeEntity> requestsTypes;
  final List<String> requestTypes;
  final String name;
  final int age;
  final String gender;
  final bool isActive;
  final bool isAvailable;
  final bool workedBefore;
  final int experienceYears;
  final LanguagesSpokenEntity languagesSpoken;

  const HouseKeepersResponse({
    required this.id,
    required this.religion,
    required this.employmentType,
    required this.nationality,
    required this.salary,
    required this.requestsTypes,
    required this.requestTypes,
    required this.name,
    required this.age,
    required this.gender,
    required this.isActive,
    required this.isAvailable,
    required this.workedBefore,
    required this.experienceYears,
    required this.languagesSpoken,
  });

  @override
  List<Object?> get props => [
        id,
        religion,
        employmentType,
        nationality,
        salary,
        requestsTypes,
        requestTypes,
        name,
        age,
        gender,
        isActive,
        isAvailable,
        workedBefore,
        experienceYears,
        languagesSpoken,
      ];
}
