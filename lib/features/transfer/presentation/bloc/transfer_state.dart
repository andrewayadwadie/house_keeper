part of 'transfer_bloc.dart';

class TransferState extends Equatable {
  final String selectedPackageId;
  final List<CustomPackageEntity>? packages;
  final RequestState packagesState;
  final String packagesMessage;
  final TransferResponseEntity? transferResponse;
  final LogintState transferState;
  final String transferMessage;
  final String date;

  const TransferState({
    this.selectedPackageId = AppConstants.empty,
    this.packages,
    this.packagesState = RequestState.loading,
    this.packagesMessage = AppConstants.empty,
    this.transferResponse,
    this.transferState = LogintState.idle,
    this.transferMessage = AppConstants.empty,
    this.date = "إدخل تاريخ الميلاد",
  });
  TransferState copyWith({
    String? selectedPackageId,
    List<CustomPackageEntity>? packages,
    RequestState? packagesState,
    String? packagesMessage,
    String? date,
    TransferResponseEntity? transferResponse,
    LogintState? transferState,
    String? transferMessage,
  }) {
    return TransferState(
      selectedPackageId: selectedPackageId ?? this.selectedPackageId,
      packages: packages ?? this.packages,
      packagesState: packagesState ?? this.packagesState,
      packagesMessage: packagesMessage ?? this.packagesMessage,
      date: date ?? this.date,
      transferResponse: transferResponse ?? this.transferResponse,
      transferState: transferState ?? this.transferState,
      transferMessage: transferMessage ?? this.transferMessage,
    );
  }

  @override
  List<Object> get props => [
        selectedPackageId,
        packagesMessage,
        packagesState,
        date,
        transferMessage,
        transferState
      ];
}
