import 'package:equatable/equatable.dart';

class TransferResponseEntity extends Equatable {
  final String id;
  final String employmentType;
  final TransferHousekeeperDetailEntity housekeeperDetail;
  final TransferStatusDetailEntity statusDetail;
  final DateTime requestDate;
  final String requesterContact;
  final String requesterFirstName;
  final String requesterLastName;
  final String requesterCity;
  final String totalPrice;
  final String price;
  final String orderId;
  final String taxAmount;
  final String housekeeper;
  final String requester;
  final String status;
  final String? customPackageId;
  final String requestType;
  final String taxId;

  const TransferResponseEntity({
    required this.id,
    required this.employmentType,
    required this.housekeeperDetail,
    required this.statusDetail,
    required this.requestDate,
    required this.requesterContact,
    required this.requesterFirstName,
    required this.requesterLastName,
    required this.requesterCity,
    required this.totalPrice,
    required this.price,
    required this.orderId,
    required this.taxAmount,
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
        requestDate,
        requesterContact,
        requesterFirstName,
        requesterLastName,
        requesterCity,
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

class TransferHousekeeperDetailEntity extends Equatable {
  final String id;
  final double salary;
  final List<TransferRequestTypeDetailEntity> requestTypesDetail;
  final List<String> requestTypes;
  final TransferReligionDetailEntity religionDetail;
  final TransferEmploymentTypeDetailEntity employmentTypeDetail;
  final TransferNationalityDetailEntity nationalityDetail;
  final String name;
  final int age;
  final String gender;
  final bool isActive;
  final bool isAvailable;
  final bool workedBefore;
  final int experienceYears;
  final TransferLanguageEntity languagesSpoken;

  const TransferHousekeeperDetailEntity({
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

class TransferRequestTypeDetailEntity extends Equatable {
  final String id;
  final String name;

  const TransferRequestTypeDetailEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

class TransferReligionDetailEntity extends Equatable {
  final String id;
  final String name;

  const TransferReligionDetailEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

class TransferEmploymentTypeDetailEntity extends Equatable {
  final String id;
  final String name;

  const TransferEmploymentTypeDetailEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

class TransferNationalityDetailEntity extends Equatable {
  final String id;
  final String nationality;
  final String? image;

  const TransferNationalityDetailEntity({
    required this.id,
    required this.nationality,
    this.image,
  });

  @override
  List<Object?> get props => [id, nationality, image];
}

class TransferLanguageEntity extends Equatable {
  final String language;

  const TransferLanguageEntity({
    required this.language,
  });

  @override
  List<Object?> get props => [language];
}

class TransferStatusDetailEntity extends Equatable {
  final String id;
  final String status;

  const TransferStatusDetailEntity({
    required this.id,
    required this.status,
  });

  @override
  List<Object?> get props => [id, status];
}
