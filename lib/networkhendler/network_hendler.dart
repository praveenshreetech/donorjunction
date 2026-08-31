// import 'dart:convert';

// import 'package:dio/dio.dart';

// class NetworkHandler {
//   static final Dio dio = Dio();

//   static Future<Map<String, dynamic>> post(var body, String endpoint) async {
//     FormData data = FormData.fromMap(body);
//     var response = await dio.post(buildUrl(endpoint),
//         data: data,
//         options: Options(headers: {
//           'Content-type': 'multipart/form-data',
//           'Accept': 'application/json',
//         }));

//     return jsonDecode(response.data);
//   }

//   static Future<dynamic> get(String endpoint) async {
//     var response = await dio.get(buildUrl(endpoint),
//         options: Options(headers: {
//           'Content-type': 'multipart/form-data',
//           'Accept': 'application/json',
//         }));
//     return jsonDecode(response.data);
//   }

//   static Future<dynamic> call(String endpoint) async {
//     var response = await dio.get(buildUrl(endpoint),
//         options: Options(headers: {
//           'Content-type': 'multipart/form-data',
//           'Accept': 'application/json',
//         }));
//     return response.data;
//   }

//   static String buildUrl(String endpoint) {
//     String host = "https://shreetechhub.com/donorjunction/";
//     final apipath = host + endpoint;

//     return apipath;
//   }

//   static String buildImageUrl(String endpoint) {
//     String host = "https://shreetechhub.com/donorjunction/assets/uploads/";
//     final apipath = host + endpoint;

//     return apipath;
//   }
// }


import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:donorjunction/values/strings.dart';

class NetworkHandler {
  static final Dio dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10), // ✅ fix zero timeout
      receiveTimeout: const Duration(seconds: 10), // ✅ fix zero timeout
      sendTimeout: const Duration(seconds: 10),    // ✅ fix zero timeout
    ),
  );

  static Future<Map<String, dynamic>> post(var body, String endpoint) async {
    String url = buildUrl(endpoint);
    try {
      print('NetworkHandler: POST to $url with body: $body');
      FormData data = FormData.fromMap(body);
      var response = await dio.post(
        url,
        data: data,
        options: Options(headers: {
          'Content-type': 'multipart/form-data',
          'Accept': 'application/json',
        }),
      );
      print('NetworkHandler: Response from $url: ${response.statusCode}');
      var decoded = response.data is String ? jsonDecode(response.data) : response.data;
      return decoded as Map<String, dynamic>;
    } on DioException catch (e) {
      print('NetworkHandler: DioError on POST to $url: ${e.message}');
      if (e.response != null) {
        print('NetworkHandler: Error response data: ${e.response?.data}');
      }
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      print('NetworkHandler: Unexpected error on POST to $url: $e');
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<dynamic> get(String endpoint) async {
    String url = buildUrl(endpoint);
    try {
      print('NetworkHandler: GET from $url');
      var response = await dio.get(
        url,
        options: Options(headers: {
          'Content-type': 'multipart/form-data',
          'Accept': 'application/json',
        }),
      );
      print('NetworkHandler: Response from $url: ${response.statusCode}');
      return response.data is String ? jsonDecode(response.data) : response.data;
    } on DioException catch (e) {
      print('NetworkHandler: DioError on GET from $url: ${e.message}');
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      print('NetworkHandler: Unexpected error on GET from $url: $e');
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<dynamic> call(String endpoint) async {
    try {
      var response = await dio.get(
        buildUrl(endpoint),
        options: Options(headers: {
          'Content-type': 'multipart/form-data',
          'Accept': 'application/json',
        }),
      );
      return response.data;
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  static String buildUrl(String endpoint) {
    if (endpoint.startsWith('http')) {
      return endpoint;
    }
    String base = AppString.baseUrl;
    if (!base.endsWith('/')) {
      base += '/';
    }
    if (endpoint.startsWith('/')) {
      endpoint = endpoint.substring(1);
    }
    return base + endpoint;
  }

  static String buildImageUrl(String endpoint) {
    if (endpoint == 'null' || endpoint.isEmpty) return ''; // ✅ null safety
    String base = AppString.imgUrl;
    if (!base.endsWith('/')) {
      base += '/';
    }
    if (endpoint.startsWith('/')) {
      endpoint = endpoint.substring(1);
    }
    return base + endpoint;
  }
}