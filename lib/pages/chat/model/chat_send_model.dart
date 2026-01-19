// ignore_for_file: non_constant_identifier_names

class ChatsendModel {
  final String sid;
  final String rid;
  final String? message;
  final String sendertype;
  final bool Ishopital;
  final String? hid;

  ChatsendModel({
    required this.sid,
    required this.rid,
    required this.sendertype,
    this.message,
    required this.Ishopital,
    this.hid,
  });
  Map<String, dynamic> tomap() {
    return <String, dynamic>{
      'sid': sid,
      'rid': rid,
      'message': message ?? "",
      'stype': sendertype,
      'type': Ishopital ? 'hospital' : '',
      'hid': hid ?? "",
    };
  }
}
