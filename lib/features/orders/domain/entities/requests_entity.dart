import 'package:equatable/equatable.dart';

class RequestsHousekeeperDetailEntity extends Equatable {
  final String id;
  final double salary;
  final List<RequestsRequestTypeDetailEntity> requestTypesDetail;
  final List<String> requestTypes;
  final RequestsReligionDetailEntity? religionDetail;
  final RequestsEmploymentTypeDetailEntity? employmentTypeDetail;
  final RequestsNationalityDetailEntity? nationalityDetail;
  final String name;
  final int age;
  final String gender;
  final bool isActive;
  final bool isAvailable;
  final bool workedBefore;
  final int experienceYears;
  // final RequestsLanguagesSpokenEntity? languagesSpoken;

  const RequestsHousekeeperDetailEntity({
    required this.id,
    required this.salary,
    required this.requestTypesDetail,
    required this.requestTypes,
    this.religionDetail,
    this.employmentTypeDetail,
    this.nationalityDetail,
    required this.name,
    required this.age,
    required this.gender,
    required this.isActive,
    required this.isAvailable,
    required this.workedBefore,
    required this.experienceYears,
    // this.languagesSpoken,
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
        // languagesSpoken,
      ];
}

class RequestsRequestTypeDetailEntity extends Equatable {
  final String id;
  final String name;

  const RequestsRequestTypeDetailEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

class RequestsReligionDetailEntity extends Equatable {
  final String id;
  final String name;

  const RequestsReligionDetailEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

class RequestsEmploymentTypeDetailEntity extends Equatable {
  final String id;
  final String name;

  const RequestsEmploymentTypeDetailEntity({
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [id, name];
}

class RequestsNationalityDetailEntity extends Equatable {
  final String id;
  final String nationality;
  final String? image;

  const RequestsNationalityDetailEntity({
    required this.id,
    required this.nationality,
    this.image,
  });

  @override
  List<Object?> get props => [id, nationality, image];
}

// class RequestsLanguagesSpokenEntity extends Equatable {
//   final String language;

//   const RequestsLanguagesSpokenEntity({
//     required this.language,
//   });

//   @override
//   List<Object?> get props => [language];
// }

class RequestsStatusDetailEntity extends Equatable {
  final String id;
  final String status;

  const RequestsStatusDetailEntity({
    required this.id,
    required this.status,
  });

  @override
  List<Object?> get props => [id, status];
}

class RequestsResponseEntity extends Equatable {
  final String id;
  final String employmentType;
  final RequestsHousekeeperDetailEntity? housekeeperDetail;
  final RequestsStatusDetailEntity? statusDetail;
  final String requesterContact;
  final DateTime requestDate;
  final String requesterFirstName;
  final String requesterLastName;
  final String requesterCity;
  final int duration;
  final String totalPrice;
  final String? price;
  final String orderId;
  final String? taxAmount;
  final String housekeeper;
  final String requester;
  final String status;
  final String? customPackageId;
  final String requestType;
  final String? taxId;

  const RequestsResponseEntity({
    required this.id,
    required this.employmentType,
    this.housekeeperDetail,
    this.statusDetail,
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
    this.taxId,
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
