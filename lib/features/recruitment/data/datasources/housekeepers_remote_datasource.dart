// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

import '../../../../core/network/error_handler.dart';
import '../../../../core/network/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/urls.dart';
import '../../../../core/services/cache_helper.dart';
import '../../../../core/services/services_locator.dart';
import '../../domain/entities/housekeepers_entity.dart';
import '../../domain/repositories/base_housekeepers_repository.dart';
import '../models/housekeepers_model.dart';

abstract class BaseHousekeepersRemoteDataSource {
  Future<Either<Failure, List<HouseKeepersResponse>>> getHousekeepers(
      HousekeeprersParameters parameters);
}

class HousekeepersRemoteDataSource implements BaseHousekeepersRemoteDataSource {
  @override
  Future<Either<Failure, List<HouseKeepersResponse>>> getHousekeepers(
      HousekeeprersParameters parameters) async {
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
            Urls.getHousekeepersApi(parameters.employmentTypeId,
                parameters.nationalityId, parameters.serviceId),
            options: Options(
              headers: {
                'Content-type': 'application/json',
                'Accept': 'application/json',
                'Authorization': 'Bearer $token',
              },
            ));

        if (response.statusCode == ResponseCode.SUCCESS ||
            response.statusCode == ResponseCode.NO_CONTENT) {
          return Right(
              List<HouseKeepersResponseModel>.from((response.data as List).map(
            (e) => HouseKeepersResponseModel.fromJson(e),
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
