part of 'authentication_bloc.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object> get props => [];
}

class ChangeObsecure extends AuthenticationEvent {
  const ChangeObsecure();
}

class ChangeConfirmObsecure extends AuthenticationEvent {
  const ChangeConfirmObsecure();
}

class SelectDateEvent extends AuthenticationEvent {
  final BuildContext context;
  const SelectDateEvent(this.context);
}

class LoginEvent extends AuthenticationEvent {
  final String phoneNumber;
  final String password;
  final BuildContext context;

  const LoginEvent(this.phoneNumber, this.password, this.context);
}

class RegisterEvent extends AuthenticationEvent {
  final String phoneNumber;
  final String password;
  final String password2;
  final String fullName;
  final String dateOfBirth;
  final String nationalID;
  final BuildContext context;

  const RegisterEvent(this.phoneNumber, this.password, this.context,
      this.password2, this.fullName, this.dateOfBirth, this.nationalID);
}
