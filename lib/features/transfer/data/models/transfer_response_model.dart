import '../../domain/entities/transfer_response_entity.dart';

class TransferResponseModel extends TransferResponseEntity {
  const TransferResponseModel({
    required super.id,
    required super.employmentType,
    required super.housekeeperDetail,
    required super.statusDetail,
    required super.requestDate,
    required super.requesterContact,
    required super.requesterFirstName,
    required super.requesterLastName,
    required super.requesterCity,
    required super.totalPrice,
    required super.price,
    required super.orderId,
    required super.taxAmount,
    required super.housekeeper,
    required super.requester,
    required super.status,
    super.customPackageId,
    required super.requestType,
    required super.taxId,
  });

  factory TransferResponseModel.fromJson(Map<String, dynamic> json) {
    return TransferResponseModel(
      id: json['id'],
      employmentType: json['employment_type'],
      housekeeperDetail:
          TransferHousekeeperDetailModel.fromJson(json['housekeeper_detail']),
      statusDetail: TransferStatusDetailModel.fromJson(json['status_detail']),
      requestDate: DateTime.parse(json['request_date']),
      requesterContact: json['requester_contact'],
      requesterFirstName: json['requester_firstName'],
      requesterLastName: json['requester_lastName'],
      requesterCity: json['requester_city'],
      totalPrice: json['total_price'],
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
}

class TransferHousekeeperDetailModel extends TransferHousekeeperDetailEntity {
  const TransferHousekeeperDetailModel({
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

  factory TransferHousekeeperDetailModel.fromJson(Map<String, dynamic> json) {
    return TransferHousekeeperDetailModel(
      id: json['id'],
      salary: json['salary'].toDouble(),
      requestTypesDetail: (json['request_types_detail'] as List)
          .map((e) => TransferRequestTypeDetailModel.fromJson(e))
          .toList(),
      requestTypes: List<String>.from(json['request_types']),
      religionDetail:
          TransferReligionDetailModel.fromJson(json['religion_detail']),
      employmentTypeDetail: TransferEmploymentTypeDetailModel.fromJson(
          json['employment_type_detail']),
      nationalityDetail:
          TransferNationalityDetailModel.fromJson(json['nationality_detail']),
      name: json['Name'],
      age: json['Age'],
      gender: json['gender'],
      isActive: json['isactive'],
      isAvailable: json['is_available'],
      workedBefore: json['worked_before'],
      experienceYears: json['experience_years'],
      languagesSpoken: TransferLanguageModel.fromJson(json['languages_spoken']),
    );
  }
}

class TransferRequestTypeDetailModel extends TransferRequestTypeDetailEntity {
  const TransferRequestTypeDetailModel({
    required super.id,
    required super.name,
  });

  factory TransferRequestTypeDetailModel.fromJson(Map<String, dynamic> json) {
    return TransferRequestTypeDetailModel(
      id: json['id'],
      name: json['name'],
    );
  }
}

class TransferReligionDetailModel extends TransferReligionDetailEntity {
  const TransferReligionDetailModel({
    required super.id,
    required super.name,
  });

  factory TransferReligionDetailModel.fromJson(Map<String, dynamic> json) {
    return TransferReligionDetailModel(
      id: json['id'],
      name: json['name'],
    );
  }
}

class TransferEmploymentTypeDetailModel
    extends TransferEmploymentTypeDetailEntity {
  const TransferEmploymentTypeDetailModel({
    required super.id,
    required super.name,
  });

  factory TransferEmploymentTypeDetailModel.fromJson(
      Map<String, dynamic> json) {
    return TransferEmploymentTypeDetailModel(
      id: json['id'],
      name: json['name'],
    );
  }
}

class TransferNationalityDetailModel extends TransferNationalityDetailEntity {
  const TransferNationalityDetailModel({
    required super.id,
    required super.nationality,
    super.image,
  });

  factory TransferNationalityDetailModel.fromJson(Map<String, dynamic> json) {
    return TransferNationalityDetailModel(
      id: json['id'],
      nationality: json['Nationality'],
      image: json['image'],
    );
  }
}

class TransferLanguageModel extends TransferLanguageEntity {
  const TransferLanguageModel({
    required super.language,
  });

  factory TransferLanguageModel.fromJson(Map<String, dynamic> json) {
    return TransferLanguageModel(
      language: json['language'],
    );
  }
}

class TransferStatusDetailModel extends TransferStatusDetailEntity {
  const TransferStatusDetailModel({
    required super.id,
    required super.status,
  });

  factory TransferStatusDetailModel.fromJson(Map<String, dynamic> json) {
    return TransferStatusDetailModel(
      id: json['id'],
      status: json['Status'],
    );
  }
}
