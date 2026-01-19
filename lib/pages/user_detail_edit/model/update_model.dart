// ignore_for_file: non_constant_identifier_names

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';

class UpdateModel {
  final String name;
  final String dob;
  final String email;
  final String gender;
  final String blood_group;
  final String last_donate;
  final String address;
  final String country;
  final String state;
  final String city;
  final String latitude;
  File? donor_img;
  final String longitude;
  final String pincode;
  final String oldimage;

  UpdateModel(
      {required this.name,
      required this.dob,
      required this.email,
      required this.gender,
      required this.blood_group,
      required this.last_donate,
      required this.address,
      required this.country,
      required this.state,
      required this.city,
      required this.latitude,
      this.donor_img,
      required this.longitude,
      required this.pincode,
      required this.oldimage});

  Future<Map<String, dynamic>> tomap() async {
    return <String, dynamic>{
      'name': name,
      'dob': dob,
      'donor_img': donor_img == null
          ? oldimage
          : await MultipartFile.fromFile(donor_img!.path.toString(),
              contentType: MediaType('image', 'png')),
      'blood_group': blood_group,
      'email': email,
      'gender': gender,
      'last_donate': last_donate,
      'address': address,
      'country': country,
      'state': state,
      "city": city,
      'latitude': latitude,
      'longitude': longitude,
      'status': '1',
      'pincode': pincode
    };
  }
}
