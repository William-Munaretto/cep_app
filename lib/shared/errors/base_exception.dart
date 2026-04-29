import 'package:cep_app/shared/constants/strings/const_strings.dart';

base class BaseException implements Exception {
  final String message;
  BaseException({String? message}) : message = message ?? ConstStrings.KdefaultErrorMessage;
}
