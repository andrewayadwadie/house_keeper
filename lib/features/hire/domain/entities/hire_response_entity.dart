import 'package:equatable/equatable.dart';

class HireResponseEntity extends Equatable {
  final String id;
  final String employmentType;
  final HireHousekeeperDetailEntity housekeeperDetail;
  final HireStatusDetailEntity statusDetail;
  final String requesterContact;
  final DateTime requestDate;
  final String requesterFirstName;
  final String requesterLastName;
  final String requesterCity;
  final int duration;
  final double totalPrice;
  final String? price;
  final String orderId;
  final String? taxAmount;
  final String housekeeper;
  final String requester;
  final String status;
  final String? customPackageId;
  final String requestType;
  final String taxId;

  const HireResponseEntity({
    required this.id,
    required this.employmentType,
    required this.housekeeperDetail,
    required this.statusDetail,
    required this.requesterContact,
    required this.requestDate,
    required this.requesterFirstName,
    required this.requesterLastName,
    required this.requesterCity,
    required this.duration,
    required this.totalPrice,
    this.price,
    required this.orderId,
    this.taxAmount,
    required this.housekeeper,
    required this.requester,
    required this.status,
    this.customPackageId,
    required this.requestType,
    required this.taxId,
  });

  @override
  List<Object?> get props => [
        id,
        employmentType,
        housekeeperDetail,
        statusDetail,
        requesterContact,
        requestDate,
        requesterFirstName,
        requesterLastName,
        requesterCity,
        duration,
        totalPrice,
        price,
        orderId,
        taxAmount,
        housekeeper,
        requester,
        status,
        customPackageId,
        requestType,
        taxId,
      ];
}

class HireHousekeeperDetailEntity extends Equatable {
  final String id;
  final double salary;
  final List<HireRequestTypesDetailEntity> requestTypesDetail;
  final List<String> requestTypes;
  final HireReligionDetailEntity religionDetail;
  final HireEmploymentTypeDetailEntity employmentTypeDetail;
  final HireNationalityDetailEntity nationalityDetail;
  final String name;
  final int age;
  final String gender;
  final bool isActive;
  final bool isAvailable;
  final bool workedBefore;
  final int experienceYears;
  final HireLanguagesSpokenEntity languagesSpoken;

  const HireHousekeeperDetailEntity({
    required this.id,
    required this.salary,
    required this.requestTypesDetail,
    required this.requestTypes,
    required this.religionDetail,
    required this.employmentTypeDetail,
    required this.nationalityDetail,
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
        salary,
        requestTypesDetail,
        requestTypes,
        religionDetail,
        employmentTypeDetail,
        nationalityDetail,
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

class HireRequestTypesDetailEntity extends Equatable {
  final String id;
  final String name;

  const HireRequestTypesDetailEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

class HireReligionDetailEntity extends Equatable {
  final String id;
  final String name;

  const HireReligionDetailEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

class HireEmploymentTypeDetailEntity extends Equatable {
  final String id;
  final String name;

  const HireEmploymentTypeDetailEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

class HireNationalityDetailEntity extends Equatable {
  final String id;
  final String nationality;
  final String? image;

  const HireNationalityDetailEntity({
    required this.id,
    required this.nationality,
    this.image,
  });

  @override
  List<Object?> get props => [id, nationality, image];
}

class HireLanguagesSpokenEntity extends Equatable {
  final String language;

  const HireLanguagesSpokenEntity({
    required this.language,
  });

  @override
  List<Object?> get props => [language];
}

class HireStatusDetailEntity extends Equatable {
  final String id;
  final String status;

  const HireStatusDetailEntity({
    required this.id,
    required this.status,
  });

  @override
  List<Object?> get props => [id, status];
}
