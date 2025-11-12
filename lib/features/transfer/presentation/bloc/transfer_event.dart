part of 'transfer_bloc.dart';

abstract class TransferEvent extends Equatable {
  const TransferEvent();

  @override
  List<Object> get props => [];
}

class SelectTransferPackage extends TransferEvent {
  final String packageId;
  const SelectTransferPackage(this.packageId);
}

class AddTransferEvent extends TransferEvent {
  final String requesterContact;
  final int duration;
  final bool testMode;
  final String requestDate;
  final String requesterFirstName;
  final String requesterLastName;
  final String requesterCity;

  final String housekeeper;
  final String requestType;
  final BuildContext context;

  const AddTransferEvent(
      this.requesterContact,
      this.testMode,
      this.duration,
      this.requestDate,
      this.requesterFirstName,
      this.requesterLastName,
      this.requesterCity,
      this.housekeeper,
      this.requestType,
      this.context);
}

class SelectTransferDateEvent extends TransferEvent {
  final BuildContext context;
  const SelectTransferDateEvent(this.context);
}
