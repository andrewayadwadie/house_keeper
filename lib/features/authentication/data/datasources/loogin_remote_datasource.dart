// ignore_for_file: deprecated_member_use

import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import '../../../../core/app/constants.dart';
import '../../../../core/services/cache_helper.dart';
import '../models/login_model.dart';

import '../../../../core/network/error_handler.dart';
import '../../../../core/network/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/urls.dart';
import '../../../../core/services/services_locator.dart';
import '../../domain/repositories/base_login_repository.dart';
import '../models/login_response_model.dart';

abstract class BaseLoginRemoteDataSource {
  Future<Either<Failure, LoginResponseModel>> postLogin(
      LoginParameters parameters);
}

class LoginRemoteDataSource implements BaseLoginRemoteDataSource {
  @override
  Future<Either<Failure, LoginResponseModel>> postLogin(
      LoginParameters parameters) async {
    if (await sl<NetworkInfoImpl>().isConnected) {
      //! its connected to internet, its safe to call API
      try {
        final LoginModel loginModel = LoginModel(
            phoneNumber: parameters.phoneNumber, password: parameters.password);

        final Map<String, dynamic> requestData = loginModel.toJson();
        Dio dio = Dio();

        (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
            (client) {
          client.badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
          return client;
        };
        final response = await dio.post(Urls.login,
            data: requestData,
            options: Options(
              headers: {
                'Content-type': 'application/json',
                'Accept': 'application/json',
              },
            ));

        if (response.statusCode == ResponseCode.SUCCESS ||
            response.statusCode == ResponseCode.NO_CONTENT) {
          await CachHelper.saveData(
              key: Constants.prefsUserAccessTokenKey,
              value: response.data['access']);
          await CachHelper.saveData(
              key: Constants.prefsUserRefreshTokenKey,
              value: response.data['refresh']);

          await CachHelper.saveData(
              key: Constants.prefsUserPhoneNumberKey,
              value: response.data['phone_number']);

          await CachHelper.saveData(
              key: Constants.prefsUserId,
              value: response.data['user_info']['id']);
          await CachHelper.saveData(
              key: Constants.prefsUserusername,
              value: response.data['user_info']['username']);
          await CachHelper.saveData(
              key: Constants.prefsUseremail,
              value: response.data['user_info']['email']);
          await CachHelper.saveData(
              key: Constants.prefsUsernationalID,
              value: response.data['user_info']['nationalID']);
          await CachHelper.saveData(
              key: Constants.prefsUserDateOfBirth,
              value: response.data['user_info']['dateOfBirth']);

          String token = await CachHelper.getToken();
          String refreshToken =
              await CachHelper.getData(key: Constants.prefsUserRefreshTokenKey);
          log("token after login : $token");
          log("refresh token after login : $refreshToken");
          return Right(LoginResponseModel.fromJson(response.data));
        } else {
          //! failure --return business error
          //! return either left
          return Left(Failure(ApiInternalStatus.FAILURE,
              response.data["non_field_errors"] ?? ResponseMessage.DEFAULT));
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
