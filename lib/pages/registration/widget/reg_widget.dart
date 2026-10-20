import 'package:donorjunction/pages/registration/controller/registration_controller.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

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

  String get monthLabel {
    if (name.isNotEmpty && name.contains('-')) {
      final parts = name.split('-');
      if (parts.length == 3 && parts[0] != "MM" && parts[0] != "Month") {
        int? m = int.tryParse(parts[0]);
        if (m != null && m >= 1 && m <= 12) {
          const months = [
            'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
            'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
          ];
          return months[m - 1];
        }
      }
    }
    return "Month";
  }

  String get dayLabel {
    if (name.isNotEmpty && name.contains('-')) {
      final parts = name.split('-');
      if (parts.length == 3 && parts[1] != "DD" && parts[1] != "Day") {
        int? d = int.tryParse(parts[1]);
        if (d != null && d >= 1 && d <= 31) {
          return d < 10 ? "0$d" : "$d";
        }
      }
    }
    return "Day";
  }

  String get yearLabel {
    if (name.isNotEmpty && name.contains('-')) {
      final parts = name.split('-');
      if (parts.length == 3 && parts[2] != "YYYY" && parts[2] != "Year") {
        int? y = int.tryParse(parts[2]);
        if (y != null && y > 1800) {
          return "$y";
        }
      }
    }
    return "Year";
  }

  void _updateDate({int? month, int? day, int? year}) {
    String currentM = "MM";
    String currentD = "DD";
    String currentY = "YYYY";

    if (registrationController.value.isNotEmpty &&
        registrationController.value.contains('-')) {
      final parts = registrationController.value.split('-');
      if (parts.length == 3) {
        currentM = parts[0];
        currentD = parts[1];
        currentY = parts[2];
      }
    }

    if (month != null) {
      currentM = month < 10 ? "0$month" : "$month";
    }
    if (day != null) {
      currentD = day < 10 ? "0$day" : "$day";
    }
    if (year != null) {
      currentY = "$year";
    }

    registrationController.value = "$currentM-$currentD-$currentY";
  }

  void _selectMonth(BuildContext context) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Select Month",
              style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp)),
          content: SizedBox(
            width: double.maxFinite,
            height: 280.h,
            child: ListView.builder(
              itemCount: months.length,
              itemBuilder: (context, index) {
                return ListTile(
                  dense: true,
                  title: Text(months[index], style: TextStyle(fontSize: 14.sp)),
                  onTap: () {
                    Navigator.pop(context);
                    _updateDate(month: index + 1);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _selectDay(BuildContext context) {
    final days = List.generate(31, (index) => index + 1);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Select Day",
              style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp)),
          content: SizedBox(
            width: double.maxFinite,
            height: 280.h,
            child: ListView.builder(
              itemCount: days.length,
              itemBuilder: (context, index) {
                return ListTile(
                  dense: true,
                  title: Text("${days[index]}", style: TextStyle(fontSize: 14.sp)),
                  onTap: () {
                    Navigator.pop(context);
                    _updateDate(day: days[index]);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _selectYear(BuildContext context) {
    final currentYear = DateTime.now().year;
    final years = List.generate(currentYear - 1920 + 1, (index) => currentYear - index);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Select Year",
              style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp)),
          content: SizedBox(
            width: double.maxFinite,
            height: 280.h,
            child: ListView.builder(
              itemCount: years.length,
              itemBuilder: (context, index) {
                return ListTile(
                  dense: true,
                  title: Text("${years[index]}", style: TextStyle(fontSize: 14.sp)),
                  onTap: () {
                    Navigator.pop(context);
                    _updateDate(year: years[index]);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isDone = false;
    if (name.isNotEmpty && name.contains('-')) {
      final parts = name.split('-');
      if (parts.length == 3) {
        int? m = int.tryParse(parts[0]);
        int? d = int.tryParse(parts[1]);
        int? y = int.tryParse(parts[2]);
        if (m != null && d != null && y != null && m >= 1 && m <= 12 && d >= 1 && d <= 31 && y > 1800) {
          isDone = true;
        }
      }
    }

    final String labelText = disname == 'Select date of birth'
        ? 'Date of Birth'
        : (disname == 'Last blood donation date'
            ? 'Last Blood Donation Date'
            : disname);

    final bool isLastDonation = disname == 'Last blood donation date';
    final bool isNeverDonated = isLastDonation &&
        (name == 'Never Donated' ||
            name == 'Last blood donation date' ||
            name.isEmpty);

    return Card(
      margin: EdgeInsets.symmetric(vertical: 12.h),
      shadowColor: AppColors.primaryblock,
      child: Container(
        height: 80.h,
        width: Get.width,
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 34.w, right: 4.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    labelText,
                    style: NeedFunction.fontstyle(
                      TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  if (isLastDonation)
                    GestureDetector(
                      onTap: () {
                        if (isNeverDonated) {
                          registrationController.value = 'Last blood donation date';
                        } else {
                          registrationController.value = 'Never Donated';
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: isNeverDonated
                              ? AppColors.primaryColor
                              : Colors.transparent,
                          border: Border.all(color: AppColors.primaryColor),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isNeverDonated
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              size: 11.sp,
                              color: isNeverDonated
                                  ? Colors.white
                                  : AppColors.primaryColor,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              'Never Donated',
                              style: NeedFunction.fontstyle(
                                TextStyle(
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.bold,
                                  color: isNeverDonated
                                      ? Colors.white
                                      : AppColors.primaryColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: 4.h),
            Row(
              children: [
                FaIcon(
                  FontAwesomeIcons.calendarDay,
                  size: 24.sp,
                  color: AppColors.primaryColor,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: InkWell(
                    onTap: () => _selectMonth(context),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 6.h, horizontal: 4.w),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.lightTextColor
                                .withValues(alpha: 0.3)),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              monthLabel,
                              overflow: TextOverflow.ellipsis,
                              style: NeedFunction.fontstyle(
                                TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w500,
                                  color: monthLabel == "Month"
                                      ? AppColors.lightTextColor
                                      : AppColors.primaryblock,
                                ),
                              ),
                            ),
                          ),
                          Icon(Icons.arrow_drop_down,
                              size: 16.sp, color: AppColors.lightTextColor),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: InkWell(
                    onTap: () => _selectDay(context),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 6.h, horizontal: 4.w),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.lightTextColor
                                .withValues(alpha: 0.3)),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              dayLabel,
                              overflow: TextOverflow.ellipsis,
                              style: NeedFunction.fontstyle(
                                TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w500,
                                  color: dayLabel == "Day"
                                      ? AppColors.lightTextColor
                                      : AppColors.primaryblock,
                                ),
                              ),
                            ),
                          ),
                          Icon(Icons.arrow_drop_down,
                              size: 16.sp, color: AppColors.lightTextColor),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: InkWell(
                    onTap: () => _selectYear(context),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 6.h, horizontal: 4.w),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.lightTextColor
                                .withValues(alpha: 0.3)),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              yearLabel,
                              overflow: TextOverflow.ellipsis,
                              style: NeedFunction.fontstyle(
                                TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w500,
                                  color: yearLabel == "Year"
                                      ? AppColors.lightTextColor
                                      : AppColors.primaryblock,
                                ),
                              ),
                            ),
                          ),
                          Icon(Icons.arrow_drop_down,
                              size: 16.sp, color: AppColors.lightTextColor),
                        ],
                      ),
                    ),
                  ),
                ),
                if (isDone)
                  Padding(
                    padding: EdgeInsets.only(left: 6.w),
                    child: Icon(
                      Icons.check,
                      size: 15.sp,
                      color: Colors.green,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
