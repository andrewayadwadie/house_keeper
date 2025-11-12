part of 'hire_bloc.dart';

abstract class HireEvent extends Equatable {
  const HireEvent();

  @override
  List<Object> get props => [];
}

class GetCustomPackageEvent extends HireEvent {
  const GetCustomPackageEvent(this.requestType);
  final String requestType;
}

class SelectPackage extends HireEvent {
  final String packageId;
  const SelectPackage(this.packageId);
}

class AddHireEvent extends HireEvent {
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

  const AddHireEvent(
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

class SelectHireDateEvent extends HireEvent {
  final BuildContext context;
  const SelectHireDateEvent(this.context);
}
