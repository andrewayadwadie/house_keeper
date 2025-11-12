import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_datetime_picker_bdaya/flutter_datetime_picker_bdaya.dart';
import 'package:intl/intl.dart';
import 'package:motion_toast/motion_toast.dart';

import '../../../../core/common_widgets/toast_widget.dart';
import '../../../../core/resources/constants_manager.dart';

import '../../../../core/utils/enums.dart';

import '../../../hire/domain/entities/custom_package_entity.dart';

import '../../../hire/domain/usecases/get_packages_usecase.dart';
import '../../../hire/presentation/screens/payment_screen.dart';
import '../../domain/entities/transfer_response_entity.dart';
import '../../domain/repositories/base_add_transfer_repository.dart';
import '../../domain/usecases/add_transfer_usecase.dart';

part 'transfer_event.dart';
part 'transfer_state.dart';

class TransferBloc extends Bloc<TransferEvent, TransferState> {
  final GetPackagesUseCase getPackagesUseCase;
  final AddTransferUseCase addTransferUseCase;
  TransferBloc(this.getPackagesUseCase, this.addTransferUseCase)
      : super(const TransferState()) {
    on<SelectTransferPackage>(_selectPackage);
    on<SelectTransferDateEvent>(_selectTransferDateEvent);
    on<AddTransferEvent>(_addTransferEvent);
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

  FutureOr<void> _selectTransferDateEvent(
      SelectTransferDateEvent event, Emitter<TransferState> emit) async {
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

  FutureOr<void> _addTransferEvent(
      AddTransferEvent event, Emitter<TransferState> emit) async {
    final result = await addTransferUseCase(AddTransferParameters(
      requesterContact: event.requesterContact,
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
          transferState: LogintState.error, transferMessage: l.message));
      MotionToast.error(
              title: const Text("Error"), description: Text(l.message))
          .show(event.context);
    }, (r) {
      emit(
        state.copyWith(transferState: LogintState.loaded, transferResponse: r),
      );
      Navigator.push(
          event.context,
          MaterialPageRoute(
              builder: (_) => PaymentScreen(
                    serviceType: ServiceType.transfer,
                    transferResponse: r,
                    firstName: event.requesterFirstName,
                    lastName: event.requesterLastName,
                    date: event.requestDate,
                    cityname: event.requesterCity,
                    phoneNumber: event.requesterContact,
                  )));
    });
  }

  FutureOr<void> _selectPackage(
      SelectTransferPackage event, Emitter<TransferState> emit) async {
    emit(
      state.copyWith(
        selectedPackageId: event.packageId,
      ),
    );
  }
}
