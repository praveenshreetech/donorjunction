import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/model/hospital_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/chat/model/chat_list_model.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChatListController extends GetxController {
  RxBool isloading = false.obs;
  RxList<DonorChatList> dChatList = <DonorChatList>[].obs;
  RxList<HChatList> hChatList = <HChatList>[].obs;
  Rx<DonorData> donor = DonorData().obs;
  RxList<DonorData> chatDonors = <DonorData>[].obs;
  RxList<HospitalDetails> chatHospitals = <HospitalDetails>[].obs;
  RxInt tabIndex = 1.obs;

  getChatList() async {
    try {
      isloading(true);
      SharedPreferences preferences = await SharedPreferences.getInstance();
      var id = preferences.getString('id');
      var results = await NetworkHandler.post(
          {'id': "$id"}, "${AppString.chatURI}getchatList");
      if (results['status'].toString() == "200") {
        ChatListModel chatListModel = ChatListModel.fromJson(results);
        dChatList.value = chatListModel.data ?? [];
        hChatList.value = chatListModel.data1 ?? [];
        chatDonors.clear();
        chatHospitals.clear();
        for (var i = 0; i < dChatList.length; i++) {
          await getchatuserdata(dChatList[i].senderId ?? "");
        }
        for (var i = 0; i < hChatList.length; i++) {
          await getchatHospital(hChatList[i].hid ?? "");
        }
      } else {
        dChatList.value = [];
        hChatList.value = [];
      }
    } catch (e) {
      print("Error fetching chat list: $e");
    } finally {
      isloading(false);
    }
  }

  getchatHospital(String id) async {
    var result = await NetworkHandler.get("${AppString.hBaseUrl}myDetails/$id");

    if (result['success']) {
      HospitalModel hospitalModel = HospitalModel.fromJson(result);
      chatHospitals.add(hospitalModel.data!);
    }
  }

  getchatuserdata(String id) async {
    var results =
        await NetworkHandler.get("${AppString.baseUrl}getDonorDet/$id");

    if (results['success']) {
      donor.value = DonorData.fromJson(results['data']);
      chatDonors.add(donor.value);
    }
  }

  @override
  void onInit() {
    getChatList();
    super.onInit();
  }
}
