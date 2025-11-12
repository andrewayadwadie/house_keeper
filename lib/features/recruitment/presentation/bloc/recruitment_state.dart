part of 'recruitment_bloc.dart';

class RecruitmentState extends Equatable {
  final String typeIndex;
  final String selectedNationalityId;
  final List<EmploymentTypesEntity>? types;
  final RequestState typesState;
  final String typesMessage;
  final LogintState recruitmentState;
  final String recruitmentMessage;

  final List<NationalitiesResponseEntity>? nationalities;
  final RequestState nationalitiesState;
  final String nationalitiesMessage;

  final List<HouseKeepersResponse>? housekeepers;
  final RequestState housekeepersState;
  final String housekeepersMessage;
  final String date;
  final bool visaStatus;
  const RecruitmentState({
    this.typeIndex = AppConstants.empty,
    this.selectedNationalityId = AppConstants.empty,
    this.types,
    this.typesState = RequestState.loading,
    this.typesMessage = AppConstants.empty,
    this.recruitmentState = LogintState.idle,
    this.recruitmentMessage = AppConstants.empty,
    this.nationalities,
    this.nationalitiesState = RequestState.loading,
    this.nationalitiesMessage = AppConstants.empty,
    this.housekeepers,
    this.housekeepersState = RequestState.loading,
    this.housekeepersMessage = AppConstants.empty,
    this.date = "إدخل تاريخ الميلاد",
    this.visaStatus = false,
  });

  RecruitmentState copyWith({
    String? typeIndex,
    String? selectedNationalityId,
    List<EmploymentTypesEntity>? types,
    RequestState? typesState,
    String? typesMessage,
    LogintState? recruitmentState,
    String? recruitmentMessage,
    List<NationalitiesResponseEntity>? nationalities,
    RequestState? nationalitiesState,
    String? nationalitiesMessage,
    List<HouseKeepersResponse>? housekeepers,
    RequestState? housekeepersState,
    String? housekeepersMessage,
    String? date,
    bool? visaStatus,
  }) {
    return RecruitmentState(
      typeIndex: typeIndex ?? this.typeIndex,
      selectedNationalityId:
          selectedNationalityId ?? this.selectedNationalityId,
      types: types ?? this.types,
      typesState: typesState ?? this.typesState,
      typesMessage: typesMessage ?? this.typesMessage,
      nationalities: nationalities ?? this.nationalities,
      nationalitiesState: nationalitiesState ?? this.nationalitiesState,
      nationalitiesMessage: nationalitiesMessage ?? this.nationalitiesMessage,
      housekeepers: housekeepers ?? this.housekeepers,
      housekeepersState: housekeepersState ?? this.housekeepersState,
      housekeepersMessage: housekeepersMessage ?? this.housekeepersMessage,
      date: date ?? this.date,
      visaStatus: visaStatus ?? this.visaStatus,
      recruitmentMessage: recruitmentMessage ?? this.recruitmentMessage,
      recruitmentState: recruitmentState ?? this.recruitmentState,
    );
  }

  @override
  List<Object> get props => [
        selectedNationalityId,
        typeIndex,
        typesMessage,
        typesState,
        date,
        nationalitiesMessage,
        nationalitiesState,
        housekeepersMessage,
        housekeepersState,
        visaStatus,
        recruitmentMessage,
        recruitmentState,
      ];
}
