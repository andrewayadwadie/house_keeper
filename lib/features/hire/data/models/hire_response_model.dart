import '../../domain/entities/hire_response_entity.dart';

class HireResponseModel extends HireResponseEntity {
  const HireResponseModel({
    required super.id,
    required super.employmentType,
    required super.housekeeperDetail,
    required super.statusDetail,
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
    required super.taxId,
  });

  factory HireResponseModel.fromJson(Map<String, dynamic> json) {
    return HireResponseModel(
      id: json['id'],
      employmentType: json['employment_type'],
      housekeeperDetail:
          HireHousekeeperDetailModel.fromJson(json['housekeeper_detail']),
      statusDetail: HireStatusDetailModel.fromJson(json['status_detail']),
      requesterContact: json['requester_contact'],
      requestDate: DateTime.parse(json['request_date']),
      requesterFirstName: json['requester_firstName'],
      requesterLastName: json['requester_lastName'],
      requesterCity: json['requester_city'],
      duration: json['duration'],
      totalPrice: double.parse(json['total_price']),
      price: json['price'],
      orderId: json['order_id'],
      taxAmount: json['tax_amount'],
      housekeeper: json['housekeeper'],
      requester: json['requester'],
      status: json['status'],
      customPackageId: json['custom_package_id'],
      requestType: json['request_type'],
      taxId: json['tax_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "employment_type": employmentType,
      "housekeeper_detail":
          (housekeeperDetail as HireHousekeeperDetailModel).toJson(),
      "status_detail": (statusDetail as HireStatusDetailModel).toJson(),
      "requester_contact": requesterContact,
      "request_date": requestDate.toIso8601String(),
      "requester_firstName": requesterFirstName,
      "requester_lastName": requesterLastName,
      "requester_city": requesterCity,
      "duration": duration,
      "total_price": totalPrice.toString(),
      "price": price,
      "order_id": orderId,
      "tax_amount": taxAmount,
      "housekeeper": housekeeper,
      "requester": requester,
      "status": status,
      "custom_package_id": customPackageId,
      "request_type": requestType,
      "tax_id": taxId,
    };
  }
}

class HireHousekeeperDetailModel extends HireHousekeeperDetailEntity {
  const HireHousekeeperDetailModel({
    required super.id,
    required super.salary,
    required super.requestTypesDetail,
    required super.requestTypes,
    required super.religionDetail,
    required super.employmentTypeDetail,
    required super.nationalityDetail,
    required super.name,
    required super.age,
    required super.gender,
    required super.isActive,
    required super.isAvailable,
    required super.workedBefore,
    required super.experienceYears,
    required super.languagesSpoken,
  });

  factory HireHousekeeperDetailModel.fromJson(Map<String, dynamic> json) {
    return HireHousekeeperDetailModel(
      id: json['id'],
      salary: json['salary'].toDouble(),
      requestTypesDetail: (json['request_types_detail'] as List)
          .map((e) => HireRequestTypesDetailModel.fromJson(e))
          .toList(),
      requestTypes: List<String>.from(json['request_types']),
      religionDetail: HireReligionDetailModel.fromJson(json['religion_detail']),
      employmentTypeDetail: HireEmploymentTypeDetailModel.fromJson(
          json['employment_type_detail']),
      nationalityDetail:
          HireNationalityDetailModel.fromJson(json['nationality_detail']),
      name: json['Name'],
      age: json['Age'],
      gender: json['gender'],
      isActive: json['isactive'],
      isAvailable: json['is_available'],
      workedBefore: json['worked_before'],
      experienceYears: json['experience_years'],
      languagesSpoken:
          HireLanguagesSpokenModel.fromJson(json['languages_spoken']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "salary": salary,
      "request_types_detail": requestTypesDetail
          .map((e) => (e as HireRequestTypesDetailModel).toJson())
          .toList(),
      "request_types": requestTypes,
      "religion_detail": (religionDetail as HireReligionDetailModel).toJson(),
      "employment_type_detail":
          (employmentTypeDetail as HireEmploymentTypeDetailModel).toJson(),
      "nationality_detail":
          (nationalityDetail as HireNationalityDetailModel).toJson(),
      "Name": name,
      "Age": age,
      "gender": gender,
      "isactive": isActive,
      "is_available": isAvailable,
      "worked_before": workedBefore,
      "experience_years": experienceYears,
      "languages_spoken":
          (languagesSpoken as HireLanguagesSpokenModel).toJson(),
    };
  }
}

class HireRequestTypesDetailModel extends HireRequestTypesDetailEntity {
  const HireRequestTypesDetailModel({
    required super.id,
    required super.name,
  });

  factory HireRequestTypesDetailModel.fromJson(Map<String, dynamic> json) {
    return HireRequestTypesDetailModel(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
    };
  }
}

class HireReligionDetailModel extends HireReligionDetailEntity {
  const HireReligionDetailModel({
    required super.id,
    required super.name,
  });

  factory HireReligionDetailModel.fromJson(Map<String, dynamic> json) {
    return HireReligionDetailModel(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
    };
  }
}

class HireEmploymentTypeDetailModel extends HireEmploymentTypeDetailEntity {
  const HireEmploymentTypeDetailModel({
    required super.id,
    required super.name,
  });

  factory HireEmploymentTypeDetailModel.fromJson(Map<String, dynamic> json) {
    return HireEmploymentTypeDetailModel(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
    };
  }
}

class HireNationalityDetailModel extends HireNationalityDetailEntity {
  const HireNationalityDetailModel({
    required super.id,
    required super.nationality,
    super.image,
  });

  factory HireNationalityDetailModel.fromJson(Map<String, dynamic> json) {
    return HireNationalityDetailModel(
      id: json['id'],
      nationality: json['Nationality'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "Nationality": nationality,
      "image": image,
    };
  }
}

class HireLanguagesSpokenModel extends HireLanguagesSpokenEntity {
  const HireLanguagesSpokenModel({
    required super.language,
  });

  factory HireLanguagesSpokenModel.fromJson(Map<String, dynamic> json) {
    return HireLanguagesSpokenModel(
      language: json['language'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "language": language,
    };
  }
}

class HireStatusDetailModel extends HireStatusDetailEntity {
  const HireStatusDetailModel({
    required super.id,
    required super.status,
  });

  factory HireStatusDetailModel.fromJson(Map<String, dynamic> json) {
    return HireStatusDetailModel(
      id: json['id'],
      status: json['Status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "Status": status,
    };
  }
}
