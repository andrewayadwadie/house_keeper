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
import '../../domain/repositories/base_add_transfer_repository.dart';
import '../models/add_transfer_model.dart';
import '../models/transfer_response_model.dart';

abstract class BaseTransferemoteDataSource {
  Future<Either<Failure, TransferResponseModel>> postTransfer(
      AddTransferParameters parameters);
}

class TransferemoteDataSource implements BaseTransferemoteDataSource {
  @override
  Future<Either<Failure, TransferResponseModel>> postTransfer(
      AddTransferParameters parameters) async {
    if (await sl<NetworkInfoImpl>().isConnected) {
      //! its connected to internet, its safe to call API
      try {
        final AddTransferModel transferModel = AddTransferModel(
            requesterContact: parameters.requesterContact,
            requestDate: parameters.requestDate,
            requesterFirstName: parameters.requesterFirstName,
            requesterLastName: parameters.requesterLastName,
            requesterCity: parameters.requesterCity,
            housekeeper: parameters.housekeeper,
            requestType: parameters.requestType,
            testMode: parameters.testMode);
        final Map<String, dynamic> requestData = transferModel.toJson();
        final String token = await CachHelper.getToken();
        Dio dio = Dio();

        (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
            (client) {
          client.badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
          return client;
        };
        final response = await dio.post(Urls.addTransfer,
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
          return Right(
              TransferResponseModel.fromJson(response.data["request_details"]));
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
