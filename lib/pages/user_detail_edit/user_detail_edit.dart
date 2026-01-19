import 'package:country_state_city_pro/country_state_city_pro.dart';
import 'package:donorjunction/pages/user_detail_edit/controller/user_edit_controller.dart';
import 'package:donorjunction/pages/user_detail_edit/widget/edit_widget.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:donorjunction/widgets/btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class UserDetailEdit extends StatelessWidget {
  UserDetailEdit({super.key});
  var userEditcontroller = Get.put(UserEditController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Obx(
            () => SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 50.h,
                  ),
                  Text(
                    "Profile Details",
                    style: NeedFunction.fontstyle(
                      TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 18.sp,
                          color: AppColors.primaryblock),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  DetailContainer(
                      userEditcontroller: userEditcontroller,
                      icon: FontAwesomeIcons.user,
                      controller: userEditcontroller.namecontroller,
                      inputType: TextInputType.name,
                      hinttext: 'Name',
                      isdone: userEditcontroller.namecheck.value),
                  FileContainer(
                    disname: 'Image',
                    ontap: userEditcontroller.pickOrgImage,
                    isdone: userEditcontroller.orgImage.value == 'Image'
                        ? false
                        : true,
                    filename: userEditcontroller.orgImage.value,
                  ),
                  DetailContainer(
                      userEditcontroller: userEditcontroller,
                      icon: FontAwesomeIcons.envelope,
                      controller: userEditcontroller.mailcontroller,
                      inputType: TextInputType.emailAddress,
                      hinttext: 'Email Address',
                      isdone: userEditcontroller.emailcheck.value),
                  DateSelect(
                    name: userEditcontroller.dob.value,
                    disname: 'Select date of birth',
                    userEditcontroller: userEditcontroller.dob,
                  ),
                  DateSelect(
                    name: userEditcontroller.donationDate.value,
                    disname: 'Last blood donation date',
                    userEditcontroller: userEditcontroller.donationDate,
                  ),
                  DropdownContainer(
                    valuename: userEditcontroller.gender,
                    userEditcontroller: userEditcontroller,
                    isdone: userEditcontroller.gender.value != 'Gender',
                    itemslist: AppString.gender,
                    check: 'Gender',
                  ),
                  DetailContainer(
                      userEditcontroller: userEditcontroller,
                      icon: FontAwesomeIcons.addressBook,
                      controller: userEditcontroller.addresscontroller,
                      inputType: TextInputType.text,
                      hinttext: 'Address',
                      isdone: userEditcontroller.adresscheck.value),
                  CountryStateCityPicker(
                      country: userEditcontroller.countrycontroller,
                      state: userEditcontroller.statecontroller,
                      city: userEditcontroller.citycontroller),
                  DetailContainer(
                      userEditcontroller: userEditcontroller,
                      icon: FontAwesomeIcons.addressCard,
                      controller: userEditcontroller.pincodecontroller,
                      inputType: TextInputType.text,
                      hinttext: 'Pincode',
                      isdone: userEditcontroller.pinchcek.value),
                  SizedBox(
                    height: 10.h,
                  ),
                  BTN(
                      ontap: userEditcontroller.orgRegistration,
                      name: "Done",
                      bgcolor: AppColors.primaryColor),
                  SizedBox(
                    height: 10.h,
                  ),
                ],
              ),
            ),
          )),
    );
  }
}
