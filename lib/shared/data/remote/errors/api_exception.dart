import 'package:cep_app/shared/data/models/api_base_model.dart';

enum ErroStatus { unauthorized, noConnection, badRequest, internalServerError, unknown }

final class ApiException extends ApiBaseModel implements Exception {
  final String identifier;
  final ErroStatus? status;
  ApiException({this.status, required this.identifier, required super.statusCode, super.message, required errorStatus});
}
