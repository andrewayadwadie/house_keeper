// ignore_for_file: deprecated_member_use

import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

import '../../../../core/app/constants.dart';
import '../../../../core/network/error_handler.dart';
import '../../../../core/network/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/urls.dart';
import '../../../../core/services/cache_helper.dart';
import '../../../../core/services/services_locator.dart';
import '../../domain/entities/housekeeper_ids_entity.dart';
import '../models/housekeeper_ids_model.dart';

abstract class BaseHousekeeperIdsRemoteDataSource {
  Future<Either<Failure, String>> getHousekeeperIds();
  Future<Either<Failure, List<SerrviceEntity>>> getServiceIds();
}

class HousekeeperIdsRemoteDataSource
    implements BaseHousekeeperIdsRemoteDataSource {
  HousekeeperIdsRemoteDataSource();
  @override
  Future<Either<Failure, String>> getHousekeeperIds() async {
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
        log("token from housekeeper remotedatasource : $token");
        final response = await dio.get(Urls.validateToken,
            options: Options(
              headers: {
                'Content-type': 'application/json',
                'Accept': 'application/json',
                'Authorization': 'Bearer $token',
              },
            ));

        if (response.statusCode == ResponseCode.SUCCESS ||
            response.statusCode == ResponseCode.NO_CONTENT) {
          return const Right(ResponseMessage.SUCCESS);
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

  @override
  Future<Either<Failure, List<SerrviceEntity>>> getServiceIds() async {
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
        log("token from housekeeper remotedatasource : $token");
        final response = await dio.get(Urls.servicesId,
            options: Options(
              headers: {
                'Content-type': 'application/json',
                'Accept': 'application/json',
                'Authorization': 'Bearer $token',
              },
            ));

        if (response.statusCode == ResponseCode.SUCCESS ||
            response.statusCode == ResponseCode.NO_CONTENT) {
          List<ServicedsModel> responseData =
              List<ServicedsModel>.from((response.data["results"] as List).map(
            (e) => ServicedsModel.fromJson(e),
          ));
          for (ServicedsModel service in responseData) {
            if (service.name == "Hire") {
              await CachHelper.saveData(
                  key: Constants.prefsHirerTypeIdlID, value: service.id);
            }
            if (service.name == "Transfer") {
              await CachHelper.saveData(
                  key: Constants.prefsTransferTypeIdlID, value: service.id);
            }
            if (service.name == "Recruitment") {
              await CachHelper.saveData(
                  key: Constants.prefsRecuitmentTypeIdlID, value: service.id);
            }
          }
          return Right(responseData);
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
