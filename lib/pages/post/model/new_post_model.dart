// ignore_for_file: non_constant_identifier_names

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';

class NewPostModel {
  final String p_id;
  final String blood_group;
  final String valid_date;
  final String unit;
  final String description;
  final String latitude;
  final String longitude;
  final String address;
  File? images;

  NewPostModel(
      {required this.p_id,
      required this.blood_group,
      required this.valid_date,
      required this.unit,
      required this.description,
      required this.latitude,
      required this.longitude,
      required this.address,
      this.images});

  Future<Map<String, dynamic>> tomap() async {
    return <String, dynamic>{
      'p_id': p_id,
      "p_type": "donor",
      'blood_group': blood_group,
      'valid_date': valid_date,
      'unit': unit,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'images': images == null
          ? ''
          : await MultipartFile.fromFile(images!.path.toString(),
              contentType: MediaType('image', 'png')),
    };
  }
}
