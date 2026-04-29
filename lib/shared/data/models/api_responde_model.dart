import 'package:cep_app/shared/data/models/api_base_model.dart';

final class ApiResponseModel<T> extends ApiBaseModel {
  final String data;
  ApiResponseModel({required this.data, required super.statusCode, super.message, String? statusMessage});
}