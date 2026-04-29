import 'dart:developer';

import 'package:cep_app/shared/data/async/either.dart';
import 'package:cep_app/shared/data/local/local_service/erros/local_exception.dart';
import 'package:cep_app/shared/data/local/local_service/local_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class SharedPreferencesService implements LocalService {
  @override
  Future<Either<LocalException, T?>> get<T>(String key) async {
    try {
      final instance = await SharedPreferences.getInstance();
      if (T == String) {
        return Right(instance.getString(key) as T?);
      } else if (T == bool) {
        return Right(instance.getBool(key) as T?);
      } else {
        return Right(null);
      }
    } catch (error, st) {
      log('Error loading local string ou bool');
      return Left(LocalException(message: 'Error loading local string ou bool'));
    }
  }

  @override
  Future<Either<LocalException, void>> set<T>(String key, T value) async {
    try {
      final instance = await SharedPreferences.getInstance();
      if (T == String) {
        await instance.setString(key, value as String);
      } else if (T == bool) {
        await instance.setBool(key, value as bool);
      } else {
        return Left(LocalException(message: 'Type not supported'));
      }

      return Right(null);
    } catch (error, st) {
      log('Error saving local string ou bool', error: error, stackTrace: st);
      return Left(LocalException(message: 'Error cathing cache. Please, try again later'));
    }
  }
}
