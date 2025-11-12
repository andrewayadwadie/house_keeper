import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_datetime_picker_bdaya/flutter_datetime_picker_bdaya.dart';
import 'package:motion_toast/motion_toast.dart';
import '../../domain/repositories/base_packages_repository.dart';
import '../screens/payment_screen.dart';
import 'package:intl/intl.dart';

import '../../../../core/common_widgets/toast_widget.dart';
import '../../../../core/resources/constants_manager.dart';

import '../../../../core/utils/enums.dart';
import '../../domain/entities/custom_package_entity.dart';
import '../../domain/entities/hire_response_entity.dart';
import '../../domain/repositories/base_add_hire_repository.dart';
import '../../domain/usecases/add_hire_usecase.dart';
import '../../domain/usecases/get_packages_usecase.dart';

part 'hire_event.dart';
part 'hire_state.dart';

class HireBloc extends Bloc<HireEvent, HireState> {
  final GetPackagesUseCase getPackagesUseCase;
  final AddHireUseCase addHireUseCase;
  HireBloc(this.getPackagesUseCase, this.addHireUseCase)
      : super(const HireState()) {
    on<GetCustomPackageEvent>(_getPackagesEvent);
    on<SelectPackage>(_selectPackage);
    on<SelectHireDateEvent>(_selectHireDateEvent);
    on<AddHireEvent>(_addHireEvent);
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

  FutureOr<void> _selectHireDateEvent(
      SelectHireDateEvent event, Emitter<HireState> emit) async {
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

  FutureOr<void> _addHireEvent(
      AddHireEvent event, Emitter<HireState> emit) async {
    final result = await addHireUseCase(AddHireParameters(
      requesterContact: event.requesterContact,
      duration: event.duration,
      requestDate: event.requestDate,
      requesterFirstName: event.requesterFirstName,
      requesterLastName: event.requesterLastName,
      requesterCity: event.requesterCity,
      housekeeper: event.housekeeper,
      requestType: event.requestType,
      testMode: event.testMode,
    ));
    result.fold((l) {
      emit(
          state.copyWith(hireState: LogintState.error, hireMessage: l.message));
      MotionToast.error(
              title: const Text("Error"), description: Text(l.message))
          .show(event.context);
    }, (r) {
      emit(
        state.copyWith(hireState: LogintState.loaded, hireResponse: r),
      );

      Navigator.push(
          event.context,
          MaterialPageRoute(
              builder: (_) => PaymentScreen(
                    serviceType: ServiceType.hire,
                    hireResponse: r,
                    firstName: event.requesterFirstName,
                    lastName: event.requesterLastName,
                    date: event.requestDate,
                    cityname: event.requesterCity,
                    phoneNumber: event.requesterContact,
                  )));
    });
  }

  FutureOr<void> _selectPackage(
      SelectPackage event, Emitter<HireState> emit) async {
    emit(
      state.copyWith(
        selectedPackageId: event.packageId,
      ),
    );
  }

  FutureOr<void> _getPackagesEvent(
      GetCustomPackageEvent event, Emitter<HireState> emit) async {
    final result = await getPackagesUseCase(
        PackageParameters(requestType: event.requestType));
    result.fold(
      (l) => emit(state.copyWith(
          packagesState: RequestState.error, packagesMessage: l.message)),
      (r) => emit(
        state.copyWith(
          packages: r,
          packagesState: RequestState.loaded,
        ),
      ),
    );
  }
}
