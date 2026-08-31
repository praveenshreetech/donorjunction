import 'package:donorjunction/pages/registration/controller/registration_controller.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DetailContainer extends StatelessWidget {
  const DetailContainer(
      {super.key,
      required this.controller,
      required this.inputType,
      required this.hinttext,
      required this.isdone,
      required this.registrationController,
      required this.icon});

  final IconData icon;
  final TextEditingController controller;
  final TextInputType inputType;
  final String hinttext;
  final bool isdone;
  final RegistrationController registrationController;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 15.h),
      shadowColor: AppColors.primaryblock,
      child: Container(
        height: 70.h,
        width: Get.width,
        padding: EdgeInsets.all(10.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FaIcon(
              icon,
              color: AppColors.primaryColor,
              size: 30.sp,
            ),
            SizedBox(
              width: 150.w,
              child: TextFormField(
                onTapOutside: (event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                onChanged: (value) {
                  registrationController.validcheck();
                },
                controller: controller,
                style: NeedFunction.fontstyle(
                  TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryblock),
                ),
                keyboardType: inputType,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: hinttext,
                  hintStyle: NeedFunction.fontstyle(
                    TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.lightTextColor),
                  ),
                ),
              ),
            ),
            Visibility(
              visible: isdone,
              child: Icon(
                Icons.check,
                size: 15.sp,
                color: Colors.green,
              ),
            )
          ],
        ),
      ),
    );
  }
}

class DropdownContainer extends StatelessWidget {
  const DropdownContainer(
      {super.key,
      required this.isdone,
      required this.itemslist,
      required this.registrationController,
      required this.valuename,
      required this.check});

  final bool isdone;
  final List<String> itemslist;
  final RxString valuename;
  final RegistrationController registrationController;
  final String check;

  @override
  Widget build(BuildContext context) {
    return Card(
        margin: EdgeInsets.symmetric(vertical: 15.h),
        shadowColor: AppColors.primaryblock,
        child: Obx(
          () => Container(
            height: 70.h,
            width: Get.width,
            padding: EdgeInsets.all(10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FaIcon(
                  FontAwesomeIcons.handHoldingDroplet,
                  size: 30.sp,
                  color: AppColors.primaryColor,
                ),
                SizedBox(
                    width: 180.w,
                    child: DropdownButtonFormField(
                        initialValue: valuename.value,
                        iconSize: 0,
                        style: NeedFunction.fontstyle(
                          TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primaryblock),
                        ),
                        focusColor: Colors.transparent,
                        decoration: const InputDecoration(
                            border: InputBorder.none,
                            hoverColor: Colors.transparent,
                            filled: true,
                            fillColor: Colors.transparent),
                        items: itemslist.map((String items) {
                          return DropdownMenuItem(
                            value: items,
                            child: Text(
                              items,
                              style: check == valuename.value
                                  ? NeedFunction.fontstyle(
                                      TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.lightTextColor),
                                    )
                                  : NeedFunction.fontstyle(
                                      TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.primaryblock),
                                    ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          valuename.value = value!;
                          registrationController.validcheck();
                        })),
                Visibility(
                  visible: isdone,
                  child: Icon(
                    Icons.check,
                    size: 15.sp,
                    color: Colors.green,
                  ),
                )
              ],
            ),
          ),
        ));
  }
}

class FileContainer extends StatelessWidget {
  const FileContainer(
      {super.key,
      required this.disname,
      required this.isdone,
      required this.ontap,
      required this.filename});

  final String disname;
  final String filename;
  final VoidCallback ontap;
  final bool isdone;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Card(
        margin: EdgeInsets.symmetric(vertical: 15.h),
        shadowColor: AppColors.primaryblock,
        child: Container(
          height: 70.h,
          width: Get.width,
          padding: EdgeInsets.all(10.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FaIcon(
                FontAwesomeIcons.user,
                size: 30.sp,
                color: AppColors.primaryColor,
              ),
              SizedBox(
                  width: 150.w,
                  child: Text(
                    filename,
                    style: NeedFunction.fontstyle(
                      filename == disname
                          ? TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.lightTextColor)
                          : TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primaryblock),
                    ),
                  )),
              Visibility(
                visible: isdone,
                child: Icon(
                  Icons.check,
                  size: 15.sp,
                  color: Colors.green,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class DateSelect extends StatelessWidget {
  const DateSelect({
    super.key,
    required this.name,
    required this.disname,
    required this.registrationController,
  });
  final String name;
  final String disname;
  final RxString registrationController;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () async {
          DateTime? datepick = await showDatePicker(
            context: context,
            firstDate: DateTime(1800),
            lastDate: DateTime.now(),
            builder: (context, child) {
              return Theme(
                data: Theme.of(context).copyWith(
                  colorScheme: ColorScheme.light(
                    primary: AppColors.primaryColor,
                    onPrimary: AppColors.primarywhite,
                    onSurface: AppColors.textColor,
                  ),
                  textButtonTheme: TextButtonThemeData(
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primaryColor,
                    ),
                  ),
                ),
                child: child!,
              );
            },
          );
          if (datepick != null) {
            registrationController.value =
                DateFormat('MM-dd-yyyy').format(datepick).toString();
          }
        },
        child: Card(
          margin: EdgeInsets.symmetric(vertical: 15.h),
          shadowColor: AppColors.primaryblock,
          child: Container(
            height: 70.h,
            width: Get.width,
            padding: EdgeInsets.all(10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FaIcon(
                  FontAwesomeIcons.calendarDay,
                  size: 30.sp,
                  color: AppColors.primaryColor,
                ),
                SizedBox(
                    width: 150.w,
                    child: Text(
                      name,
                      style: NeedFunction.fontstyle(
                        name == disname
                            ? TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.lightTextColor)
                            : TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryblock),
                      ),
                    )),
                Visibility(
                  visible: name != disname,
                  child: Icon(
                    Icons.check,
                    size: 15.sp,
                    color: Colors.green,
                  ),
                )
              ],
            ),
          ),
        ));
  }
}
