// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:house_keeper/core/resources/constants_manager.dart';
import 'package:house_keeper/features/recruitment/data/models/nationalities_model.dart';
import 'package:house_keeper/features/recruitment/domain/entities/nationalities_entity.dart';

import '../../../../core/network/error_handler.dart';
import '../../../../core/network/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/urls.dart';
import '../../../../core/services/cache_helper.dart';
import '../../../../core/services/services_locator.dart';
import '../../domain/repositories/base_nationalities_repositorry.dart';

abstract class BaseNationalitiesRemoteDataSource {
  Future<Either<Failure, List<NationalitiesResponseEntity>>> getNationalities(
      NationalitiesParameters parameters);
}

class NationalitiesRemoteDataSource
    implements BaseNationalitiesRemoteDataSource {
  @override
  Future<Either<Failure, List<NationalitiesResponseEntity>>> getNationalities(
      NationalitiesParameters parameters) async {
    if (await sl<NetworkInfoImpl>().isConnected) {
      //! its connected to internet, its safe to call API
      try {
        final String token = await CachHelper.getToken();
        Dio dio = Dio();
        (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
            (client) {
          client.badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
          return client;
        };

        final response = await dio.get(
            Urls.getNtionalitiesApi(AppConstants.recruitmentServiceId),
            options: Options(
              headers: {
                'Content-type': 'application/json',
                'Accept': 'application/json',
                'Authorization': 'Bearer $token',
              },
            ));

        if (response.statusCode == ResponseCode.SUCCESS ||
            response.statusCode == ResponseCode.NO_CONTENT) {
          return Right(List<NationalitiesResponseModel>.from(
              (response.data["results"] as List).map(
            (e) => NationalitiesResponseModel.fromJson(e),
          )));
        } else {
          //! failure --return business error
          //! return either left
          return Left(Failure(ApiInternalStatus.FAILURE,
              response.data['detail'] ?? ResponseMessage.DEFAULT));
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      //! return internet connection error
      //! return either left
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }
}
