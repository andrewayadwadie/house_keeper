import 'package:equatable/equatable.dart';

class AddTransferEntity extends Equatable {
  final String requesterContact;
  final bool testMode;
  final String requestDate;
  final String requesterFirstName;
  final String requesterLastName;
  final String requesterCity;

  final String housekeeper;
  final String requestType;

  const AddTransferEntity({
    required this.requesterContact,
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
        requestDate,
        requesterFirstName,
        requesterLastName,
        requesterCity,
        housekeeper,
        requestType,
        testMode
      ];
}
