part of 'hire_bloc.dart';

class HireState extends Equatable {
  final String selectedPackageId;
  final List<CustomPackageEntity>? packages;
  final RequestState packagesState;
  final String packagesMessage;
  final HireResponseEntity? hireResponse;
  final LogintState hireState;
  final String hireMessage;
  final String date;

  const HireState({
    this.selectedPackageId = AppConstants.empty,
    this.packages,
    this.packagesState = RequestState.loading,
    this.packagesMessage = AppConstants.empty,
    this.hireResponse,
    this.hireState = LogintState.idle,
    this.hireMessage = AppConstants.empty,
    this.date = "إدخل تاريخ الميلاد",
  });
  HireState copyWith({
    String? selectedPackageId,
    List<CustomPackageEntity>? packages,
    RequestState? packagesState,
    String? packagesMessage,
    String? date,
    HireResponseEntity? hireResponse,
    LogintState? hireState,
    String? hireMessage,
  }) {
    return HireState(
      selectedPackageId: selectedPackageId ?? this.selectedPackageId,
      packages: packages ?? this.packages,
      packagesState: packagesState ?? this.packagesState,
      packagesMessage: packagesMessage ?? this.packagesMessage,
      date: date ?? this.date,
      hireResponse: hireResponse ?? this.hireResponse,
      hireState: hireState ?? this.hireState,
      hireMessage: hireMessage ?? this.hireMessage,
    );
  }

  @override
  List<Object> get props => [
        selectedPackageId,
        packagesMessage,
        packagesState,
        date,
        hireMessage,
        hireState
      ];
}
