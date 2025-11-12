import 'package:edfapg_sdk/edfapg_sdk.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/app/app.dart';
import 'core/resources/constants_manager.dart';
import 'core/services/cache_helper.dart';
import 'core/services/services_locator.dart';
import 'features/authentication/presentation/bloc/authentication_bloc.dart';
import 'features/hire/presentation/bloc/hire_bloc.dart';

import 'features/recruitment/presentation/bloc/recruitment_bloc.dart';
import 'features/splash/presentation/bloc/splash_bloc.dart';
import 'features/transfer/presentation/bloc/transfer_bloc.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ServicesLocator().init();
  CachHelper.init();
  EdfaPgSdk.instance.config(
      key: AppConstants.clientKey,
      password: AppConstants.clientPassword,
      enableDebug: true);

  runApp(MultiBlocProvider(providers: [
    BlocProvider<AuthenticationBloc>(
      create: (context) => sl<AuthenticationBloc>(),
    ),
    BlocProvider<HireBloc>(
      create: (context) => sl<HireBloc>(),
    ),
    BlocProvider<TransferBloc>(
      create: (context) => sl<TransferBloc>(),
    ),
    BlocProvider<RecruitmentBloc>(
      create: (context) => sl<RecruitmentBloc>(),
    ),
    BlocProvider<SplashBloc>(
      create: (context) => sl<SplashBloc>()
        ..add(const GetHouseKeeperIdsEvent())
        ..add(const GetServiceIdsEvent()),
    ),
  ], child: MyApp()));
}
