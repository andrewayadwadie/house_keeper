import '../../domain/entities/housekeepers_entity.dart';

// Model for Religion
class ReligionModel extends ReligionEntity {
  const ReligionModel({
    required super.id,
    required super.name,
  });

  factory ReligionModel.fromJson(Map<String, dynamic> json) {
    return ReligionModel(
      id: json['id'] ?? '', // Default to an empty string if null
      name: json['name'] ?? '', // Default to an empty string if null
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}

// Model for EmploymentType
class EmploymentTypeModel extends EmploymentTypeEntity {
  const EmploymentTypeModel({
    required super.id,
    required super.name,
  });

  factory EmploymentTypeModel.fromJson(Map<String, dynamic> json) {
    return EmploymentTypeModel(
      id: json['id'] ?? '', // Default to an empty string if null
      name: json['name'] ?? '', // Default to an empty string if null
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}

// Model for Nationality
class NationalityModel extends NationalityEntity {
  const NationalityModel({
    required super.id,
    required super.nationality,
  });

  factory NationalityModel.fromJson(Map<String, dynamic> json) {
    return NationalityModel(
      id: json['id'] ?? '', // Default to an empty string if null
      nationality:
          json['Nationality'] ?? '', // Default to an empty string if null
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'Nationality': nationality,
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
      id: json['id'] ?? '', // Default to an empty string if null
      name: json['name'] ?? '', // Default to an empty string if null
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };
}

// Model for LanguagesSpoken
class LanguagesSpokenModel extends LanguagesSpokenEntity {
  const LanguagesSpokenModel({required super.language});

  factory LanguagesSpokenModel.fromJson(Map<String, dynamic> json) {
    return LanguagesSpokenModel(
      language: json['language'] ?? '', // Default to an empty string if null
    );
  }

  Map<String, dynamic> toJson() => {
        'language': language,
      };
}

// Model for Housekeeper
class HouseKeepersResponseModel extends HouseKeepersResponse {
  const HouseKeepersResponseModel({
    required super.id,
    required super.religion,
    required super.employmentType,
    required super.nationality,
    required super.salary,
    required super.requestsTypes,
    required super.requestTypes,
    required super.name,
    required super.age,
    required super.gender,
    required super.isActive,
    required super.isAvailable,
    required super.workedBefore,
    required super.experienceYears,
    required super.languagesSpoken,
  });

  factory HouseKeepersResponseModel.fromJson(Map<String, dynamic> json) {
    return HouseKeepersResponseModel(
      id: json['id'] ?? '', // Default to an empty string if null
      religion: json['religion'] != null
          ? ReligionModel.fromJson(json['religion'])
          : const ReligionModel(id: '', name: ''), // Default to empty if null
      employmentType: json['employment_type'] != null
          ? EmploymentTypeModel.fromJson(json['employment_type'])
          : const EmploymentTypeModel(
              id: '', name: ''), // Default to empty if null
      nationality: json['nationality'] != null
          ? NationalityModel.fromJson(json['nationality'])
          : const NationalityModel(
              id: '', nationality: ''), // Default to empty if null
      salary: json['salary']?.toDouble() ?? 0.0, // Default to 0.0 if null
      requestsTypes: (json['requests_types'] as List?)
              ?.map((e) => RequestTypeModel.fromJson(e))
              .toList() ??
          [], // Default to an empty list if null
      requestTypes: List<String>.from(
          json['request_types'] ?? []), // Default to an empty list if null
      name: json['Name'] ?? '', // Default to an empty string if null
      age: json['Age'] ?? 0, // Default to 0 if null
      gender: json['gender'] ?? '', // Default to an empty string if null
      isActive: json['isactive'] ?? false, // Default to false if null
      isAvailable: json['is_available'] ?? false, // Default to false if null
      workedBefore: json['worked_before'] ?? false, // Default to false if null
      experienceYears: json['experience_years'] ?? 0, // Default to 0 if null
      languagesSpoken: json['languages_spoken'] != null
          ? LanguagesSpokenModel.fromJson(json['languages_spoken'])
          : const LanguagesSpokenModel(
              language: ''), // Default to empty if null
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'religion': (religion as ReligionModel).toJson(),
        'employment_type': (employmentType as EmploymentTypeModel).toJson(),
        'nationality': (nationality as NationalityModel).toJson(),
        'salary': salary,
        'requests_types':
            requestsTypes.map((e) => (e as RequestTypeModel).toJson()).toList(),
        'request_types': requestTypes,
        'Name': name,
        'Age': age,
        'gender': gender,
        'isactive': isActive,
        'is_available': isAvailable,
        'worked_before': workedBefore,
        'experience_years': experienceYears,
        'languages_spoken': (languagesSpoken as LanguagesSpokenModel).toJson(),
      };
}
