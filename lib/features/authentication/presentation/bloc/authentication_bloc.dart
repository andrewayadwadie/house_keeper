import 'dart:async';
import 'dart:core';
import '../../domain/repositories/base_register_repository.dart';
import 'package:intl/intl.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_datetime_picker_bdaya/flutter_datetime_picker_bdaya.dart';

import '../../../../core/common_widgets/toast_widget.dart';
import '../../../../core/resources/constants_manager.dart';
import '../../../../core/resources/routes_manager.dart';

import '../../../../core/utils/enums.dart';
import '../../domain/entities/login_response_entity.dart';
import '../../domain/entities/regiter_response_entity.dart';
import '../../domain/repositories/base_login_repository.dart';
import '../../domain/usecases/post_login.dart';
import '../../domain/usecases/post_register.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final PostLoginUseCase postLoginUseCase;
  final PostRegisterUseCase postRegisterUseCase;
  AuthenticationBloc(this.postLoginUseCase, this.postRegisterUseCase)
      : super(const AuthenticationState()) {
    on<ChangeObsecure>(_changeVisibilty);
    on<ChangeConfirmObsecure>(_changeCoVisibilty);
    on<LoginEvent>(_login);
    on<SelectDateEvent>(_selectDate);
    on<RegisterEvent>(_register);
  }
  void showToast(BuildContext context, String message,
      {Duration duration = const Duration(seconds: 2)}) {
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

  FutureOr _changeVisibilty(
      ChangeObsecure event, Emitter<AuthenticationState> emit) {
    emit(state.copyWith(visiabilty: !state.visiabilty));
  }

  FutureOr _selectDate(
      SelectDateEvent event, Emitter<AuthenticationState> emit) async {
    final DateTime now = DateTime.now();

    final DateTime? pickedDate = await DatePickerBdaya.showDatePicker(
      event.context,
      showTitleActions: true,
      currentTime: now,
      minTime: DateTime(1890), // Dynamically set minTime
      maxTime: now,
    );

    if (pickedDate == null) return;

    final String formatted = DateFormat('yyyy-MM-dd').format(pickedDate);

    emit(state.copyWith(date: formatted));
  }

  FutureOr _changeCoVisibilty(
      ChangeConfirmObsecure event, Emitter<AuthenticationState> emit) {
    emit(state.copyWith(cOvisiabilty: !state.cOvisiabilty));
  }

  FutureOr _login(LoginEvent event, Emitter<AuthenticationState> emit) async {
    emit(state.copyWith(loginState: LogintState.loading));

    final result = await postLoginUseCase(
        LoginParameters(event.phoneNumber, event.password));
    result.fold(
      (l) {
        emit(state.copyWith(
            loginState: LogintState.error, loginErrorMessage: l.message));
        showToast(event.context, state.loginErrorMessage);
      },
      (r) async {
        emit(
          state.copyWith(
            loginResponse: r,
            loginState: LogintState.loaded,
          ),
        );
        Navigator.pushReplacementNamed(event.context, Routes.homeScreenRoute);
      },
    );
  }

  FutureOr _register(
      RegisterEvent event, Emitter<AuthenticationState> emit) async {
    emit(state.copyWith(registerState: RegisterState.loading));

    final result = await postRegisterUseCase(RegisterParameters(
        event.fullName,
        event.password2,
        event.dateOfBirth,
        event.nationalID,
        event.phoneNumber,
        event.password));
    result.fold(
      (l) {
        emit(state.copyWith(
            registerState: RegisterState.error,
            registerErrorMessage: l.message));
        showToast(event.context, state.registerErrorMessage);
      },
      (r) async {
        emit(
          state.copyWith(
            registerResponse: r,
            registerState: RegisterState.loaded,
          ),
        );
        Navigator.pushReplacementNamed(event.context, Routes.loginScreenRoute);
      },
    );
  }
}
