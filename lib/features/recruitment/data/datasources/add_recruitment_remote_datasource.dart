// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:house_keeper/features/recruitment/data/models/add_recruitment_modedl.dart';

import '../../../../core/network/error_handler.dart';
import '../../../../core/network/failure.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/urls.dart';
import '../../../../core/services/cache_helper.dart';
import '../../../../core/services/services_locator.dart';
import '../../domain/repositories/base_add_recruitment_repository.dart';

abstract class BaseRecuirtmentemoteDataSource {
  Future<Either<Failure, String>> postRecruitment(
      AddRecruitmentParameters parameters);
}

class RecuirtmentemoteDataSource implements BaseRecuirtmentemoteDataSource {
  @override
  Future<Either<Failure, String>> postRecruitment(
      AddRecruitmentParameters parameters) async {
    if (await sl<NetworkInfoImpl>().isConnected) {
      //! its connected to internet, its safe to call API
      try {
        final AddRecruitmentModel recruitmentModel = AddRecruitmentModel(
            requesterContact: parameters.requesterContact,
            visaStatus: parameters.visaStatus,
            requestDate: parameters.requestDate,
            requesterFirstName: parameters.requesterFirstName,
            requesterLastName: parameters.requesterLastName,
            requesterCity: parameters.requesterCity,
            housekeeper: parameters.housekeeper,
            requestType: parameters.requestType,
            testMode: parameters.testMode);
        final Map<String, dynamic> requestData = recruitmentModel.toJson();
        final String token = await CachHelper.getToken();
        Dio dio = Dio();

        (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
            (client) {
          client.badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
          return client;
        };
        final response = await dio.post(Urls.addRecruitment,
            data: requestData,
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
        }
        if (response.statusCode == ResponseCode.INTERNAL_SERVER_ERROR &&
            response.data["message"] ==
                "Failed to send notification: Number(s) is empty or incorrect") {
          return Left(Failure(ApiInternalStatus.FAILURE,
              "تم تاك1يد طلبك ولكن يوجد مشكلة فى ارسال الاشعارات"));
        } else {
          //! failure --return business error
          //! return either left
          return Left(Failure(ApiInternalStatus.FAILURE,
              response.data["message"] ?? ResponseMessage.DEFAULT));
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
