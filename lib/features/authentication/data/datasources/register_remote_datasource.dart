// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import '../../domain/repositories/base_register_repository.dart';

import '../../../../core/network/error_handler.dart';
import '../../../../core/network/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/urls.dart';
import '../../../../core/services/services_locator.dart';
import '../models/register_model.dart';
import '../models/register_response_model.dart';

abstract class BaseRegisterRemoteDataSource {
  Future<Either<Failure, RegisterResponseModel>> postRegister(
      RegisterParameters parameters);
}

class RegisterRemoteDataSource implements BaseRegisterRemoteDataSource {
  @override
  Future<Either<Failure, RegisterResponseModel>> postRegister(
      RegisterParameters parameters) async {
    if (await sl<NetworkInfoImpl>().isConnected) {
      //! its connected to internet, its safe to call API
      try {
        final RegisterModel registerModel = RegisterModel(
            phoneNumber: parameters.phoneNumber,
            password: parameters.password,
            fullName: parameters.fullName,
            dateOfBirth: parameters.dateOfBirth,
            nationalID: parameters.nationalID,
            password2: parameters.password2);

        final Map<String, dynamic> requestData = registerModel.toJson();
        requestData.addAll({"test_mode": true});
        Dio dio = Dio();

        (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
            (client) {
          client.badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
          return client;
        };
        final response = await dio.post(Urls.register,
            data: requestData,
            options: Options(
              headers: {
                'Content-type': 'application/json',
                'Accept': 'application/json',
              },
            ));

        if (response.statusCode == ResponseCode.SUCCESS ||
            response.statusCode == ResponseCode.NO_CONTENT) {
          return Right(RegisterResponseModel.fromJson(response.data));
        } else {
          //! failure --return business error
          //! return either left
          return Left(Failure(ApiInternalStatus.FAILURE,
              response.data ?? ResponseMessage.DEFAULT));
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
