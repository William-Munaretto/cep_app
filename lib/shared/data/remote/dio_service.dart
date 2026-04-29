import 'dart:developer';
import 'dart:io';

import 'package:cep_app/shared/data/async/either.dart';
import 'package:cep_app/shared/data/models/api_responde_model.dart';
import 'package:cep_app/shared/data/remote/api_service.dart';
import 'package:cep_app/shared/data/remote/errors/api_exception.dart';
import 'package:dio/dio.dart';

final class DioService implements ApiService {
  final Dio _dio;

  DioService(this._dio);
  @override
  Future<Either<ApiException, ApiResponseModel>> get<T>(String endpoint, {Map<String, dynamic>? queryParams}) async {
    try {
      final Response(:data, :statusCode, :statusMessage) = await _dio.get(endpoint, queryParameters: queryParams);
      return Right(ApiResponseModel<T>(data: data, statusCode: statusCode, statusMessage: statusMessage));
    } on SocketException catch (error, st) {
      const identifier = 'Socket Exception on Get Request';
      log(identifier, error: error, stackTrace: st);
      return Left(ApiException(identifier: identifier, statusCode: 1, errorStatus: ErroStatus.noConnection));
    } on DioException catch (error, st) {
      final identifier = 'Dio Exception on Get Request';
      log(identifier, error: error, stackTrace: st);
      final status = switch (error.type) {
        DioExceptionType.connectionTimeout || DioExceptionType.sendTimeout || DioExceptionType.receiveTimeout => ErroStatus.noConnection,
        DioExceptionType.badResponse => switch (error.response?.statusCode) {
            400 => ErroStatus.badRequest,
            401 => ErroStatus.unauthorized,
            500 => ErroStatus.internalServerError,
            _ => ErroStatus.unknown
          },
        _ => ErroStatus.unknown
      };
      return Left(ApiException(identifier: identifier, statusCode: error.response?.statusCode ?? 1, errorStatus: status));
    } catch (error, st) {
      const identifier = 'Unknown Exception on Get Request';
      log(identifier, error: error, stackTrace: st);
      return Left(ApiException(identifier: identifier, statusCode: 1, errorStatus: ErroStatus.unknown));
    }
  }
}
