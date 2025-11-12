import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_datetime_picker_bdaya/flutter_datetime_picker_bdaya.dart';
import 'package:intl/intl.dart';
import 'package:motion_toast/motion_toast.dart';
import '../../../../core/common_widgets/toast_widget.dart';
import '../../../../core/resources/constants_manager.dart';
import '../../../../core/resources/routes_manager.dart';
import '../../../../core/usecase/base_usecase.dart';
import '../../domain/entities/housekeepers_entity.dart';
import '../../domain/repositories/base_add_recruitment_repository.dart';
import '../../domain/repositories/base_housekeepers_repository.dart';
import '../../domain/usecases/add_recruitment_usecase.dart';
import '../../domain/usecases/get_employment_types_usecase.dart';

import '../../../../core/utils/enums.dart';
import '../../domain/entities/nationalities_entity.dart';
import '../../domain/entities/types_entity.dart';
import '../../domain/repositories/base_nationalities_repositorry.dart';
import '../../domain/usecases/get_housekeepers_usecase.dart';
import '../../domain/usecases/get_nationalities_usecase.dart';

part 'recruitment_event.dart';
part 'recruitment_state.dart';

class RecruitmentBloc extends Bloc<RecruitmentEvent, RecruitmentState> {
  final GetEmploymentTypesUseCase getEmploymentTypesUseCase;
  final GetNationalitiesUseCase getNationalitiesUseCase;
  final GetHousekeepersUseCase getHousekeepersUseCase;
  final AddRecruitmentUseCase addRecruitmentUseCase;

  RecruitmentBloc(
    this.getEmploymentTypesUseCase,
    this.getNationalitiesUseCase,
    this.getHousekeepersUseCase,
    this.addRecruitmentUseCase, // Inject the use case
  ) : super(const RecruitmentState()) {
    on<SelectRecruitmentTypeEvent>(_selectRecruitmentTypeEvent);
    on<SelectNationalityIdEvent>(_selectNationalityIdEvent);
    on<GetEmploymentTypesEvent>(_getEmploymentTypesEvent);
    on<GetNationalities>(_getNationalitiesEvent);
    on<GetHousekeepers>(_getHousekeepersEvent);
    on<SelectRecruitmentDateEvent>(_selectDate);
    on<SelectVisaStatusEvent>(_selectVisaStatusEvent);
    on<AddRecruitmentEvent>(_addRecruitmentEvent);
  }
  void showToast(BuildContext context, String message,
      {Duration duration = const Duration(seconds: 4)}) {
    OverlayState? overlayState = Overlay.of(context);
    OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          bottom: 32.0,
          left: 0,
          right: 0,
          child: Center(
            child: CustomToast(
              message: message,
              duration: duration,
            ),
          ),
        );
      },
    );

    overlayState.insert(overlayEntry);

    Future.delayed(duration, () {
      overlayEntry.remove();
    });
  }

  FutureOr<void> _selectDate(
      SelectRecruitmentDateEvent event, Emitter<RecruitmentState> emit) async {
    final DateTime now = DateTime.now();

    final DateTime? pickedDate = await DatePickerBdaya.showDatePicker(
      event.context,
      showTitleActions: true,
      currentTime: now,
      minTime: DateTime(1890), // Dynamically set minTime
      maxTime: now,
    );

    if (pickedDate == null) return;

    String formatted = DateFormat('yyyy-MM-dd').format(pickedDate);

    emit(state.copyWith(date: formatted));
  }

  FutureOr<void> _selectRecruitmentTypeEvent(
      SelectRecruitmentTypeEvent event, Emitter<RecruitmentState> emit) async {
    emit(state.copyWith(typeIndex: event.typeIndex));
  }

  FutureOr<void> _selectVisaStatusEvent(
      SelectVisaStatusEvent event, Emitter<RecruitmentState> emit) async {
    emit(state.copyWith(visaStatus: event.visaStatus));
  }

  FutureOr<void> _selectNationalityIdEvent(
      SelectNationalityIdEvent event, Emitter<RecruitmentState> emit) async {
    emit(state.copyWith(selectedNationalityId: event.selectedNationalityId));
  }

  FutureOr<void> _getEmploymentTypesEvent(
      GetEmploymentTypesEvent event, Emitter<RecruitmentState> emit) async {
    final result = await getEmploymentTypesUseCase(NoParameters());
    result.fold(
      (l) => emit(state.copyWith(
          typesState: RequestState.error, typesMessage: l.message)),
      (r) => emit(
        state.copyWith(
          types: r,
          typesState: RequestState.loaded,
        ),
      ),
    );
  }

  FutureOr<void> _getNationalitiesEvent(
      GetNationalities event, Emitter<RecruitmentState> emit) async {
    final result = await getNationalitiesUseCase(
        NationalitiesParameters(event.requestTypeId));
    result.fold(
      (l) => emit(state.copyWith(
          nationalitiesState: RequestState.error,
          nationalitiesMessage: l.message)),
      (r) => emit(
        state.copyWith(
          nationalities: r,
          nationalitiesState: RequestState.loaded,
        ),
      ),
    );
  }

  FutureOr<void> _getHousekeepersEvent(
      GetHousekeepers event, Emitter<RecruitmentState> emit) async {
    final result = await getHousekeepersUseCase(HousekeeprersParameters(
      event.employmentId,
      event.nationalitiesId,
      event.serviceId,
    ));
    result.fold(
      (l) => emit(state.copyWith(
          housekeepersState: RequestState.error,
          housekeepersMessage: l.message)),
      (r) => emit(
        state.copyWith(
          housekeepers: r,
          housekeepersState: RequestState.loaded,
        ),
      ),
    );
  }

  FutureOr<void> _addRecruitmentEvent(
      AddRecruitmentEvent event, Emitter<RecruitmentState> emit) async {
    final result = await addRecruitmentUseCase(AddRecruitmentParameters(
      requesterContact: event.requesterContact,
      visaStatus: event.visaStatus,
      requestDate: event.requestDate,
      requesterFirstName: event.requesterFirstName,
      requesterLastName: event.requesterLastName,
      requesterCity: event.requesterCity,
      housekeeper: event.housekeeper,
      requestType: event.requestType,
      testMode: event.testMode,
    ));
    result.fold((l) {
      emit(state.copyWith(
          recruitmentState: LogintState.error, recruitmentMessage: l.message));
      MotionToast.error(
              title: const Text("Error"), description: Text(l.message))
          .show(event.context);
    }, (r) {
      emit(
        state.copyWith(
          recruitmentState: LogintState.loaded,
        ),
      );

      Navigator.pushReplacementNamed(
          event.context, Routes.recruitmentSuccesstRoute);
    });
  }
}
