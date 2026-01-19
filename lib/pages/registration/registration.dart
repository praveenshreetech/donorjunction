import 'package:country_state_city_pro/country_state_city_pro.dart';
import 'package:donorjunction/pages/registration/controller/registration_controller.dart';
import 'package:donorjunction/pages/registration/widget/reg_widget.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:donorjunction/widgets/btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class Registration extends StatelessWidget {
  Registration({super.key});
  var registrationcontroller = Get.put(RegistrationController());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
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
                      "Donor Details",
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
                        registrationController: registrationcontroller,
                        icon: FontAwesomeIcons.user,
                        controller: registrationcontroller.namecontroller,
                        inputType: TextInputType.name,
                        hinttext: 'Name',
                        isdone: registrationcontroller.namecheck.value),
                    FileContainer(
                      disname: 'Image',
                      ontap: registrationcontroller.pickOrgImage,
                      isdone: registrationcontroller.orgImage.value == 'Image'
                          ? false
                          : true,
                      filename: registrationcontroller.orgImage.value,
                    ),
                    DetailContainer(
                        registrationController: registrationcontroller,
                        icon: FontAwesomeIcons.envelope,
                        controller: registrationcontroller.mailcontroller,
                        inputType: TextInputType.emailAddress,
                        hinttext: 'Email Address',
                        isdone: registrationcontroller.emailcheck.value),
                    DropdownContainer(
                        valuename: registrationcontroller.blood,
                        check: 'Select blood group',
                        registrationController: registrationcontroller,
                        isdone: registrationcontroller.bloodcheck.value,
                        itemslist: AppString.organizationcategory),
                    DateSelect(
                      name: registrationcontroller.dob.value,
                      disname: 'Select date of birth',
                      registrationController: registrationcontroller.dob,
                    ),
                    DateSelect(
                      name: registrationcontroller.donationDate.value,
                      disname: 'Last blood donation date',
                      registrationController:
                          registrationcontroller.donationDate,
                    ),
                    DropdownContainer(
                      valuename: registrationcontroller.gender,
                      registrationController: registrationcontroller,
                      isdone: registrationcontroller.gender.value != 'Gender',
                      itemslist: AppString.gender,
                      check: 'Gender',
                    ),
                    DetailContainer(
                        registrationController: registrationcontroller,
                        icon: FontAwesomeIcons.addressBook,
                        controller: registrationcontroller.addresscontroller,
                        inputType: TextInputType.text,
                        hinttext: 'Address',
                        isdone: registrationcontroller.adresscheck.value),
                    CountryStateCityPicker(
                        country: registrationcontroller.countrycontroller,
                        state: registrationcontroller.statecontroller,
                        city: registrationcontroller.citycontroller),
                    DetailContainer(
                        registrationController: registrationcontroller,
                        icon: FontAwesomeIcons.addressCard,
                        controller: registrationcontroller.pincodecontroller,
                        inputType: TextInputType.text,
                        hinttext: 'Pincode',
                        isdone: registrationcontroller.pinchcek.value),
                    SizedBox(
                      height: 10.h,
                    ),
                    BTN(
                        ontap: registrationcontroller.orgRegistration,
                        name: "Done",
                        bgcolor: AppColors.primaryColor),
                    SizedBox(
                      height: 10.h,
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }
}
