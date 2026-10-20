import 'dart:async';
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
  Timer? timer;

  getChatList({bool showLoader = true}) async {
    try {
      if (showLoader && chatDonors.isEmpty && chatHospitals.isEmpty) {
        isloading(true);
      }
      SharedPreferences preferences = await SharedPreferences.getInstance();
      var id = preferences.getString('id');
      if (id == null || id.isEmpty) return;

      var results = await NetworkHandler.post(
          {'id': "$id"}, "${AppString.chatURI}getchatList");
      if (results['status'].toString() == "200") {
        ChatListModel chatListModel = ChatListModel.fromJson(results);
        dChatList.value = chatListModel.data ?? [];
        hChatList.value = chatListModel.data1 ?? [];

        List<DonorData> newDonors = [];
        for (var i = 0; i < dChatList.length; i++) {
          var donorData = await fetchDonorUserData(dChatList[i].senderId ?? "");
          if (donorData != null) {
            newDonors.add(donorData);
          }
        }
        chatDonors.value = newDonors;

        List<HospitalDetails> newHospitals = [];
        for (var i = 0; i < hChatList.length; i++) {
          var hospitalData = await fetchHospitalData(hChatList[i].hid ?? "");
          if (hospitalData != null) {
            newHospitals.add(hospitalData);
          }
        }
        chatHospitals.value = newHospitals;
      } else {
        dChatList.value = [];
        hChatList.value = [];
        chatDonors.clear();
        chatHospitals.clear();
      }
    } catch (e) {
      print("Error fetching chat list: $e");
    } finally {
      isloading(false);
    }
  }

  Future<HospitalDetails?> fetchHospitalData(String id) async {
    try {
      var result = await NetworkHandler.get("${AppString.hBaseUrl}myDetails/$id");
      if (result['success']) {
        HospitalModel hospitalModel = HospitalModel.fromJson(result);
        return hospitalModel.data;
      }
    } catch (e) {
      print("Error fetching hospital data: $e");
    }
    return null;
  }

  Future<DonorData?> fetchDonorUserData(String id) async {
    try {
      var results =
          await NetworkHandler.get("${AppString.baseUrl}getDonorDet/$id");
      if (results['success']) {
        return DonorData.fromJson(results['data']);
      }
    } catch (e) {
      print("Error fetching donor user data: $e");
    }
    return null;
  }

  @override
  void onInit() {
    getChatList();
    timer = Timer.periodic(const Duration(seconds: 5), (t) {
      getChatList(showLoader: false);
    });
    super.onInit();
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }
}
