import '../../domain/entities/add_recruitment_entity.dart';

class AddRecruitmentModel extends AddRecruitmentEntity {
  const AddRecruitmentModel({
    required super.requesterContact,
    required super.visaStatus,
    required super.requestDate,
    required super.requesterFirstName,
    required super.requesterLastName,
    required super.requesterCity,
    required super.housekeeper,
    required super.requestType,
    required super.testMode,
  });

  factory AddRecruitmentModel.fromJson(Map<String, dynamic> json) {
    return AddRecruitmentModel(
      requesterContact: json['requester_contact'],
      visaStatus: json['visa_status'],
      requestDate: json['request_date'],
      requesterFirstName: json['requester_firstName'],
      requesterLastName: json['requester_lastName'],
      requesterCity: json['requester_city'],
      housekeeper: json['housekeeper'],
      requestType: json['request_type'],
      testMode: json['test_mode'],
    );
  }

  Map<String, dynamic> toJson() => {
        'requester_contact': requesterContact,
        'visa_status': visaStatus,
        'request_date': requestDate,
        'requester_firstName': requesterFirstName,
        'requester_lastName': requesterLastName,
        'requester_city': requesterCity,
        'housekeeper': housekeeper,
        'request_type': requestType,
        'test_mode': testMode,
      };
}
