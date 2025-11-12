part of 'recruitment_bloc.dart';

abstract class RecruitmentEvent extends Equatable {
  const RecruitmentEvent();

  @override
  List<Object> get props => [];
}

class SelectRecruitmentTypeEvent extends RecruitmentEvent {
  final String typeIndex;

  const SelectRecruitmentTypeEvent(this.typeIndex);
}

class SelectNationalityIdEvent extends RecruitmentEvent {
  final String selectedNationalityId;

  const SelectNationalityIdEvent(this.selectedNationalityId);
}

class GetEmploymentTypesEvent extends RecruitmentEvent {
  const GetEmploymentTypesEvent();
}

class GetNationalities extends RecruitmentEvent {
  final String requestTypeId;
  const GetNationalities(this.requestTypeId);
}

class GetHousekeepers extends RecruitmentEvent {
  final String serviceId;
  final String nationalitiesId;
  final String employmentId;

  const GetHousekeepers(
    this.serviceId,
    this.nationalitiesId,
    this.employmentId,
  );
}

class SelectRecruitmentDateEvent extends RecruitmentEvent {
  final BuildContext context;
  const SelectRecruitmentDateEvent(this.context);
}

class SelectVisaStatusEvent extends RecruitmentEvent {
  final bool visaStatus;
  const SelectVisaStatusEvent(this.visaStatus);
}

class AddRecruitmentEvent extends RecruitmentEvent {
  final String requesterContact;
  final bool visaStatus;
  final bool testMode;
  final String requestDate;
  final String requesterFirstName;
  final String requesterLastName;
  final String requesterCity;

  final String housekeeper;
  final String requestType;
  final BuildContext context;

  const AddRecruitmentEvent(
      this.requesterContact,
      this.testMode,
      this.visaStatus,
      this.requestDate,
      this.requesterFirstName,
      this.requesterLastName,
      this.requesterCity,
      this.housekeeper,
      this.requestType,
      this.context);
}
