import 'package:get_it/get_it.dart';
import '../../features/hire/presentation/bloc/hire_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../features/authentication/data/datasources/loogin_remote_datasource.dart';
import '../../features/authentication/data/datasources/register_remote_datasource.dart';
import '../../features/authentication/data/repositories/login_repository.dart';
import '../../features/authentication/data/repositories/register_repository.dart';
import '../../features/authentication/domain/repositories/base_login_repository.dart';
import '../../features/authentication/domain/repositories/base_register_repository.dart';
import '../../features/authentication/domain/usecases/post_login.dart';
import '../../features/authentication/domain/usecases/post_register.dart';
import '../../features/authentication/presentation/bloc/authentication_bloc.dart';
import '../../features/hire/data/datasources/add_hire_remote_datasource.dart';
import '../../features/hire/data/datasources/packages_remote_datasource.dart';
import '../../features/hire/data/repositories/add_hire_repository.dart';
import '../../features/hire/data/repositories/packages_repository.dart';
import '../../features/hire/domain/repositories/base_add_hire_repository.dart';
import '../../features/hire/domain/repositories/base_packages_repository.dart';
import '../../features/hire/domain/usecases/add_hire_usecase.dart';
import '../../features/hire/domain/usecases/get_packages_usecase.dart';
import '../../features/orders/data/datasources/get_requests_remote_datasource.dart';
import '../../features/orders/data/repositories/requests_repository.dart';
import '../../features/orders/domain/repositories/base_requests_repository.dart';
import '../../features/orders/domain/usecases/get_requests_usecase.dart';
import '../../features/orders/presentation/bloc/orders_bloc.dart';
import '../../features/recruitment/data/datasources/add_recruitment_remote_datasource.dart';
import '../../features/recruitment/data/datasources/employment_type_remote_datasource.dart';

import '../../features/recruitment/data/datasources/housekeepers_remote_datasource.dart';
import '../../features/recruitment/data/datasources/nationalities_rermote_datasource.dart';
import '../../features/recruitment/data/repositories/add_recruitment_repository.dart';
import '../../features/recruitment/data/repositories/housekeeper_repository.dart';
import '../../features/recruitment/data/repositories/nationalities_repository.dart';
import '../../features/recruitment/data/repositories/types_repository.dart';
import '../../features/recruitment/domain/repositories/base_add_recruitment_repository.dart';
import '../../features/recruitment/domain/repositories/base_housekeepers_repository.dart';
import '../../features/recruitment/domain/repositories/base_nationalities_repositorry.dart';
import '../../features/recruitment/domain/repositories/base_types_repository.dart';
import '../../features/recruitment/domain/usecases/add_recruitment_usecase.dart';
import '../../features/recruitment/domain/usecases/get_employment_types_usecase.dart';
import '../../features/recruitment/domain/usecases/get_housekeepers_usecase.dart';
import '../../features/recruitment/domain/usecases/get_nationalities_usecase.dart';
import '../../features/recruitment/presentation/bloc/recruitment_bloc.dart';
import '../../features/splash/data/datasources/housekeeper_ids_remote_datasource.dart';
import '../../features/splash/data/repositories/housekeeper_ids_repository.dart';
import '../../features/splash/domain/repositories/base_housekeeper_ids_repository.dart';
import '../../features/splash/domain/usecases/get_housekeeper_ids.dart';
import '../../features/splash/domain/usecases/get_service_ids.dart';
import '../../features/splash/presentation/bloc/splash_bloc.dart';
import '../../features/transfer/data/datasources/add_transfer_remote_datasource.dart';
import '../../features/transfer/data/repositories/add_transfer_repository.dart';
import '../../features/transfer/domain/repositories/base_add_transfer_repository.dart';
import '../../features/transfer/domain/usecases/add_transfer_usecase.dart';
import '../../features/transfer/presentation/bloc/transfer_bloc.dart';
import '../network/network_info.dart';

final sl = GetIt.instance;

class ServicesLocator {
  void init() {
    //! Network Info
    sl.registerLazySingleton(
        () => NetworkInfoImpl(InternetConnectionChecker()));

    //! Bloc
    sl.registerFactory(() => AuthenticationBloc(sl(), sl()));
    sl.registerFactory(() => SplashBloc(sl(), sl()));
    sl.registerFactory(() => RecruitmentBloc(sl(), sl(), sl(), sl()));
    sl.registerFactory(() => HireBloc(sl(), sl()));
    sl.registerFactory(() => TransferBloc(sl(), sl()));
    sl.registerFactory(() => OrdersBloc(sl()));

    //! Use Cases
    sl.registerLazySingleton(() => PostLoginUseCase(sl()));
    sl.registerLazySingleton(() => PostRegisterUseCase(sl()));
    sl.registerLazySingleton(() => GetHousekeeperIdsUseCase(sl()));
    sl.registerLazySingleton(() => GetEmploymentTypesUseCase(sl()));
    sl.registerLazySingleton(() => GetNationalitiesUseCase(sl()));
    sl.registerLazySingleton(() => GetHousekeepersUseCase(sl()));
    sl.registerLazySingleton(() => GetPackagesUseCase(sl()));
    sl.registerLazySingleton(() => GetSerrvicesUseCase(sl()));
    sl.registerLazySingleton(() => AddRecruitmentUseCase(sl()));
    sl.registerLazySingleton(() => AddHireUseCase(sl()));
    sl.registerLazySingleton(() => AddTransferUseCase(sl()));
    sl.registerLazySingleton(() => GetRequestsUseCase(sl()));

    //!Repository
    sl.registerLazySingleton<BasLoginRepository>(() => LoginRepository(sl()));
    sl.registerLazySingleton<BasRegisterRepository>(
        () => RegisterRepository(sl()));
    sl.registerLazySingleton<BasHousekeeperIdsRepository>(
        () => HousekeeperIdsRepository(sl()));
    sl.registerLazySingleton<BaseEmploymentTypeRepository>(
        () => EmploymentTypeRepository(sl()));
    sl.registerLazySingleton<BaseNationalitiesRepository>(
        () => NationalitiesRepository(sl()));
    sl.registerLazySingleton<BaseHouseKeepersRepository>(
        () => HouseKeepersRepository(sl()));
    sl.registerLazySingleton<BasePackagesRepository>(
        () => PackagesRepository(sl()));
    sl.registerLazySingleton<BaseRecruitmentRepository>(
        () => RecruitmentRepository(sl()));
    sl.registerLazySingleton<BaseHireRepository>(() => HireRepository(sl()));
    sl.registerLazySingleton<BaseTransferRepository>(
        () => TransferRepository(sl()));
    sl.registerLazySingleton<BaseRequestsRepository>(
        () => RequestsRepository(sl()));

    //! Data Sources
    sl.registerLazySingleton<BaseLoginRemoteDataSource>(
        () => LoginRemoteDataSource());
    sl.registerLazySingleton<BaseRegisterRemoteDataSource>(
        () => RegisterRemoteDataSource());
    sl.registerLazySingleton<BaseHousekeeperIdsRemoteDataSource>(
        () => HousekeeperIdsRemoteDataSource());
    sl.registerLazySingleton<BaseEmploymentTypesRemoteDataSource>(
        () => EmploymentTypesRemoteDataSource());
    sl.registerLazySingleton<BaseNationalitiesRemoteDataSource>(
        () => NationalitiesRemoteDataSource());
    sl.registerLazySingleton<BaseHousekeepersRemoteDataSource>(
        () => HousekeepersRemoteDataSource());
    sl.registerLazySingleton<BasePackagesRemoteDataSource>(
        () => PackagesemoteDataSource());
    sl.registerLazySingleton<BaseRecuirtmentemoteDataSource>(
        () => RecuirtmentemoteDataSource());
    sl.registerLazySingleton<BaseHireemoteDataSource>(
        () => HireemoteDataSource());
    sl.registerLazySingleton<BaseTransferemoteDataSource>(
        () => TransferemoteDataSource());
    sl.registerLazySingleton<BaseRequestsRemoteDataSource>(
        () => RequestsRemoteDataSource());
  }
}
