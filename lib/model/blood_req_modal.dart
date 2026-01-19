// ignore_for_file: non_constant_identifier_names

class BLoodReqModel {
  final String p_id;
  final String d_id;
  final String name;
  final String mobile_number;
  final String blood_group;

  BLoodReqModel({
    required this.p_id,
    required this.d_id,
    required this.name,
    required this.mobile_number,
    required this.blood_group,
  });

  Future<Map<String, dynamic>> tomap() async {
    return <String, dynamic>{
      'p_id': p_id,
      'd_id': d_id,
      'blood_group': blood_group,
      'name': name,
      'mobile_number': mobile_number,
    };
  }
}
