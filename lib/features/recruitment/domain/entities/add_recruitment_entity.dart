import 'package:equatable/equatable.dart';

class AddRecruitmentEntity extends Equatable {
  final String requesterContact;
  final bool visaStatus;
  final bool testMode;
  final String requestDate;
  final String requesterFirstName;
  final String requesterLastName;
  final String requesterCity;

  final String housekeeper;
  final String requestType;

  const AddRecruitmentEntity({
    required this.requesterContact,
    required this.visaStatus,
    required this.requestDate,
    required this.requesterFirstName,
    required this.requesterLastName,
    required this.requesterCity,
    required this.housekeeper,
    required this.requestType,
    required this.testMode,
  });

  @override
  List<Object?> get props => [
        requesterContact,
        visaStatus,
        requestDate,
        requesterFirstName,
        requesterLastName,
        requesterCity,
        housekeeper,
        requestType,
        testMode
      ];
}
