part of 'authentication_bloc.dart';

class AuthenticationState extends Equatable {
  final bool visiabilty;
  final bool cOvisiabilty;

  final LoginResponseEntity? loginResponse;
  final LogintState loginState;
  final String loginErrorMessage;
  final RegisterResponseEntity? registerResponse;
  final RegisterState registerState;
  final String registerErrorMessage;
  final String date;

  const AuthenticationState({
    this.visiabilty = true,
    this.cOvisiabilty = true,
    this.loginResponse,
    this.loginState = LogintState.idle,
    this.loginErrorMessage = AppConstants.empty,
    this.registerResponse,
    this.registerState = RegisterState.idle,
    this.registerErrorMessage = AppConstants.empty,
    this.date = "إدخل تاريخ الميلاد",
  });

  AuthenticationState copyWith({
    bool? visiabilty,
    bool? cOvisiabilty,
    LoginResponseEntity? loginResponse,
    LogintState? loginState,
    String? loginErrorMessage,
    RegisterResponseEntity? registerResponse,
    RegisterState? registerState,
    String? registerErrorMessage,
    String? date,
  }) {
    return AuthenticationState(
      visiabilty: visiabilty ?? this.visiabilty,
      cOvisiabilty: cOvisiabilty ?? this.cOvisiabilty,
      loginResponse: loginResponse ?? this.loginResponse,
      loginState: loginState ?? this.loginState,
      loginErrorMessage: loginErrorMessage ?? this.loginErrorMessage,
      date: date ?? this.date,
      registerResponse: registerResponse ?? this.registerResponse,
      registerState: registerState ?? this.registerState,
      registerErrorMessage: registerErrorMessage ?? this.registerErrorMessage,
    );
  }

  @override
  List<Object> get props => [
        visiabilty,
        cOvisiabilty,
        loginState,
        loginErrorMessage,
        date,
        registerErrorMessage,
        registerState,
      ];
}
