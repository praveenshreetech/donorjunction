import 'dart:convert';

import 'package:dio/dio.dart';

class NetworkHandler {
  static final Dio dio = Dio();

  static Future<Map<String, dynamic>> post(var body, String endpoint) async {
    FormData data = FormData.fromMap(body);
    var response = await dio.post(buildUrl(endpoint),
        data: data,
        options: Options(headers: {
          'Content-type': 'multipart/form-data',
          'Accept': 'application/json',
        }));

    return jsonDecode(response.data);
  }

  static Future<dynamic> get(String endpoint) async {
    var response = await dio.get(buildUrl(endpoint),
        options: Options(headers: {
          'Content-type': 'multipart/form-data',
          'Accept': 'application/json',
        }));
    return jsonDecode(response.data);
  }

  static Future<dynamic> call(String endpoint) async {
    var response = await dio.get(buildUrl(endpoint),
        options: Options(headers: {
          'Content-type': 'multipart/form-data',
          'Accept': 'application/json',
        }));
    return response.data;
  }

  static String buildUrl(String endpoint) {
    String host = "https://shreetechhub.com/donorjunction/";
    final apipath = host + endpoint;

    return apipath;
  }

  static String buildImageUrl(String endpoint) {
    String host = "https://shreetechhub.com/donorjunction/assets/uploads/";
    final apipath = host + endpoint;

    return apipath;
  }
}
