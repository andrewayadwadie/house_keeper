import '../../domain/entities/add_hire_entity.dart';

class AddHireModel extends AddHireEntity {
  const AddHireModel({
    required super.requesterContact,
    required super.duration,
    required super.requestDate,
    required super.requesterFirstName,
    required super.requesterLastName,
    required super.requesterCity,
    required super.housekeeper,
    required super.requestType,
    required super.testMode,
  });

  factory AddHireModel.fromJson(Map<String, dynamic> json) {
    return AddHireModel(
      requesterContact: json['requester_contact'],
      duration: json['duration'],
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
        'duration': duration,
        'request_date': requestDate,
        'requester_firstName': requesterFirstName,
        'requester_lastName': requesterLastName,
        'requester_city': requesterCity,
        'housekeeper': housekeeper,
        'request_type': requestType,
        'test_mode': testMode,
      };
}
