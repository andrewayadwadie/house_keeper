import 'package:equatable/equatable.dart';

class AddHireEntity extends Equatable {
  final String requesterContact;
  final bool testMode;
  final String requestDate;
  final String requesterFirstName;
  final String requesterLastName;
  final String requesterCity;
  final int duration;
  final String housekeeper;
  final String requestType;

  const AddHireEntity({
    required this.requesterContact,
    required this.requestDate,
    required this.requesterFirstName,
    required this.requesterLastName,
    required this.requesterCity,
    required this.housekeeper,
    required this.requestType,
    required this.testMode,
    required this.duration,
  });

  @override
  List<Object?> get props => [
        requesterContact,
        requestDate,
        requesterFirstName,
        requesterLastName,
        requesterCity,
        housekeeper,
        requestType,
        testMode,
        duration
      ];
}
