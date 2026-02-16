// ignore_for_file: avoid_print

import 'dart:developer';
import 'dart:io';
import 'package:b2b_souq/controllers/global_controller.dart';
import 'package:b2b_souq/init.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/widgets/custom_alert.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class AppInterceptor extends Interceptor {
  bool _isLoggingOut = false;
  GlobalController? get _globalOrNull {
    try {
      return Get.find<GlobalController>();
    } catch (_) {
      return null;
    }
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    try {
      final token = _globalOrNull?.token?.trim();
      final usercode = _globalOrNull?.usercode?.trim();

      options.headers[HttpHeaders.acceptHeader] = "application/json";
      options.headers[HttpHeaders.contentTypeHeader] = "application/json";
      options.headers['online_token'] = "$token";
      options.headers['user_code'] = "$usercode";
      handler.next(options);
    } catch (e, st) {
      log('[AppInterceptor] Error setting headers: $e');
      (st);
      handler.next(options);
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final path = err.requestOptions.path;

    if (path.contains('/user-login')) {
      handler.next(err);
      return;
    }

    if (err.response?.statusCode == 401) {
      _forceLogout();
    } else if (_isServerError(err)) {
      _handleServerError();
    }

    handler.next(err);
  }

  void _forceLogout() async {
    if (_isLoggingOut) return;
    _isLoggingOut = true;
    final globalcontroller = Get.find<GlobalController>();
    await globalcontroller.logout(Get.context!);

    try {
      await showDialog(
        context: navigatorKey.currentContext!,
        builder: (context) => const CustomAlertDialog(title: "Unauthenticated"),
      ).whenComplete(() {
        navigatorKey.currentContext!.goNamed(loginRoute);
      });
    } catch (e, st) {
      log('[AppInterceptor] Error showing logout dialog: $e');
      print(st);
    } finally {
      _isLoggingOut = false;
    }
  }
}

bool _isServerError(DioException err) {
  return err.type == DioExceptionType.connectionTimeout ||
      err.type == DioExceptionType.receiveTimeout ||
      err.type == DioExceptionType.sendTimeout ||
      err.type == DioExceptionType.connectionError ||
      err.response == null ||
      (err.response?.statusCode ?? 0) >= 500;
}

void _handleServerError() {
  final ctx = navigatorKey.currentContext;
  if (ctx == null) return;

  ctx.goNamed(maintenanceRoute);
}
