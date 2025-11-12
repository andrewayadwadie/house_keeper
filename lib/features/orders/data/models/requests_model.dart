import '../../domain/entities/requests_entity.dart';

class RequestsResponseModel extends RequestsResponseEntity {
  const RequestsResponseModel({
    required super.id,
    required super.employmentType,
    super.housekeeperDetail,
    super.statusDetail,
    required super.requesterContact,
    required super.requestDate,
    required super.requesterFirstName,
    required super.requesterLastName,
    required super.requesterCity,
    required super.duration,
    required super.totalPrice,
    super.price,
    required super.orderId,
    super.taxAmount,
    required super.housekeeper,
    required super.requester,
    required super.status,
    super.customPackageId,
    required super.requestType,
    super.taxId,
  });

  factory RequestsResponseModel.fromJson(Map<String, dynamic> json) {
    return RequestsResponseModel(
      id: json['id'] as String,
      employmentType: json['employment_type'] as String,
      housekeeperDetail: json['housekeeper_detail'] != null
          ? RequestsHousekeeperDetailModel.fromJson(json['housekeeper_detail'])
          : null,
      statusDetail: json['status_detail'] != null
          ? RequestsStatusDetailModel.fromJson(json['status_detail'])
          : null,
      requesterContact: json['requester_contact'] as String,
      requestDate: DateTime.parse(json['request_date'] as String),
      requesterFirstName: json['requester_firstName'] as String,
      requesterLastName: json['requester_lastName'] as String,
      requesterCity: json['requester_city'] as String,
      duration: json['duration'] ?? 0,
      totalPrice: json['total_price'] as String,
      price: json['price'] as String?,
      orderId: json['order_id'] as String,
      taxAmount: json['tax_amount'] as String?,
      housekeeper: json['housekeeper'] as String,
      requester: json['requester'] as String,
      status: json['status'] as String,
      customPackageId: json['custom_package_id'] as String?,
      requestType: json['request_type'] as String,
      taxId: json['tax_id'] as String?,
    );
  }
}

class RequestsHousekeeperDetailModel extends RequestsHousekeeperDetailEntity {
  const RequestsHousekeeperDetailModel({
    required super.id,
    required super.salary,
    required super.requestTypesDetail,
    required super.requestTypes,
    super.religionDetail,
    super.employmentTypeDetail,
    super.nationalityDetail,
    required super.name,
    required super.age,
    required super.gender,
    required super.isActive,
    required super.isAvailable,
    required super.workedBefore,
    required super.experienceYears,
    // super.languagesSpoken,
  });

  factory RequestsHousekeeperDetailModel.fromJson(Map<String, dynamic> json) {
    return RequestsHousekeeperDetailModel(
      id: json['id'] as String,
      salary: (json['salary'] as num).toDouble(),
      requestTypesDetail: (json['request_types_detail'] as List)
          .map((e) => RequestsRequestTypeDetailModel.fromJson(e))
          .toList(),
      requestTypes: List<String>.from(json['request_types']),
      religionDetail: json['religion_detail'] != null
          ? RequestsReligionDetailModel.fromJson(json['religion_detail'])
          : null,
      employmentTypeDetail: json['employment_type_detail'] != null
          ? RequestsEmploymentTypeDetailModel.fromJson(
              json['employment_type_detail'])
          : null,
      nationalityDetail: json['nationality_detail'] != null
          ? RequestsNationalityDetailModel.fromJson(json['nationality_detail'])
          : null,
      name: json['Name'] as String,
      age: json['Age'] as int,
      gender: json['gender'] as String,
      isActive: json['isactive'] as bool,
      isAvailable: json['is_available'] as bool,
      workedBefore: json['worked_before'] as bool,
      experienceYears: json['experience_years'] as int,
      // languagesSpoken: json['languages_spoken'] != null
      //     ? RequestsLanguagesSpokenModel.fromJson(json['languages_spoken'])
      //     : null,
    );
  }
}

class RequestsRequestTypeDetailModel extends RequestsRequestTypeDetailEntity {
  const RequestsRequestTypeDetailModel({
    required super.id,
    required super.name,
  });

  factory RequestsRequestTypeDetailModel.fromJson(Map<String, dynamic> json) {
    return RequestsRequestTypeDetailModel(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class RequestsReligionDetailModel extends RequestsReligionDetailEntity {
  const RequestsReligionDetailModel({
    required super.id,
    required super.name,
  });

  factory RequestsReligionDetailModel.fromJson(Map<String, dynamic> json) {
    return RequestsReligionDetailModel(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class RequestsEmploymentTypeDetailModel
    extends RequestsEmploymentTypeDetailEntity {
  const RequestsEmploymentTypeDetailModel({
    required super.id,
    required super.name,
  });

  factory RequestsEmploymentTypeDetailModel.fromJson(
      Map<String, dynamic> json) {
    return RequestsEmploymentTypeDetailModel(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class RequestsNationalityDetailModel extends RequestsNationalityDetailEntity {
  const RequestsNationalityDetailModel({
    required super.id,
    required super.nationality,
    super.image,
  });

  factory RequestsNationalityDetailModel.fromJson(Map<String, dynamic> json) {
    return RequestsNationalityDetailModel(
      id: json['id'] as String,
      nationality: json['Nationality'] as String,
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'Nationality': nationality,
      'image': image,
    };
  }
}

// class RequestsLanguagesSpokenModel extends RequestsLanguagesSpokenEntity {
//   const RequestsLanguagesSpokenModel({
//     required super.language,
//   });

//   factory RequestsLanguagesSpokenModel.fromJson(Map<String, dynamic> json) {
//     return RequestsLanguagesSpokenModel(
//       language: json['language'] as String,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'language': language,
//     };
//   }
// }

class RequestsStatusDetailModel extends RequestsStatusDetailEntity {
  const RequestsStatusDetailModel({
    required super.id,
    required super.status,
  });

  factory RequestsStatusDetailModel.fromJson(Map<String, dynamic> json) {
    return RequestsStatusDetailModel(
      id: json['id'] as String,
      status: json['Status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'Status': status,
    };
  }
}
