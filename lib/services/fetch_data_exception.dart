import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

class FetchDataException implements Exception {
  final String message;
  final int? statusCode;

  FetchDataException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

/// Handles DioException and throws readable, WEB-SAFE errors
Never handleDioException(DioException e) {
  // Response received from server
  if (e.response != null) {
    throw FetchDataException(
      'something_went_wrong'.tr(),
      statusCode: e.response?.statusCode,
    );
  }

  // No response → network / timeout / offline
  throw FetchDataException(
    'no_internet_connection'.tr(),
  );
}
