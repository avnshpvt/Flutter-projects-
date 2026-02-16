
import 'package:b2b_souq/rest/interceptor.dart';
import 'package:b2b_souq/utils/config.dart';
import 'package:b2b_souq/views/login/model/loginmodel.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:retrofit/retrofit.dart';

part 'rest.g.dart';

final RestClient client = RestClient(
  Dio(
      BaseOptions(
        baseUrl: Config().baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
      ),
    )
    ..interceptors.add(
      PrettyDioLogger(
        requestHeader: kDebugMode,
        requestBody: kDebugMode,
        responseHeader: kDebugMode,
        responseBody: kDebugMode,
      ),
    )
    ..interceptors.add(AppInterceptor()),
  baseUrl: Config().baseUrl,
);

@RestApi(baseUrl: "")
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  @POST('/user-login')
  Future<LoginModel> login({
    @Part(name: 'email_or_phone') required String email,
    @Part(name: 'password') required String password,
  });

  @POST('/user-logout')
  Future<dynamic> logout();
}
