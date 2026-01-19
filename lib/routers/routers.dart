import 'package:donorjunction/pages/bottombar/bottombar.dart';
import 'package:donorjunction/pages/certification/certification.dart';
import 'package:donorjunction/pages/certification/certification_view.dart';
import 'package:donorjunction/pages/chat/chat_list.dart';
import 'package:donorjunction/pages/chat/chat_page.dart';
import 'package:donorjunction/pages/login/done.dart';
import 'package:donorjunction/pages/login/mobilenumber.dart';
import 'package:donorjunction/pages/login/otpverification.dart';
import 'package:donorjunction/pages/login/welcome.dart';
import 'package:donorjunction/pages/logout/logout.dart';
import 'package:donorjunction/pages/map_view/map_view.dart';
import 'package:donorjunction/pages/notification/notification.dart';
import 'package:donorjunction/pages/notification/notification_view.dart';
import 'package:donorjunction/pages/post/addpost.dart';
import 'package:donorjunction/pages/post/post.dart';
import 'package:donorjunction/pages/post/post_view.dart';
import 'package:donorjunction/pages/registration/registration.dart';
import 'package:donorjunction/pages/settings/settings.dart';
import 'package:donorjunction/pages/splash/splash.dart';
import 'package:donorjunction/pages/termsand_privacy/termsand_privacy.dart';
import 'package:donorjunction/pages/tips/tips.dart';
import 'package:donorjunction/pages/tips/tips_view.dart';
import 'package:donorjunction/pages/user_detail_edit/user_detail_edit.dart';
import 'package:get/get.dart';

class AppRouters {
  static String splash = '/splash';
  static String getsplash() => splash;

  static String welcome = '/welcome';
  static String getwelcome() => welcome;

  static String mobile = '/mobile';
  static String getmobile() => mobile;

  static String otp = '/otp';
  static String getotp() => otp;

  static String done = '/done';
  static String getdone() => done;

  static String bottombar = '/bottombar';
  static String getbottombar() => bottombar;

  static String registration = '/registration';
  static String getregistration() => registration;

  static String tipsview = '/tipsview';
  static String gettipsview() => tipsview;

  static String post = '/Post';
  static String getpost() => post;

  static String addpost = '/addpost';
  static String getaddpost() => addpost;

  static String postview = '/postview';
  static String getpostview() => postview;

  static String certification = '/certification';
  static String getcertification() => certification;

  static String certificationview = '/certificationview';
  static String getcertificationview() => certificationview;

  static String notification = '/notification';
  static String getnotification() => notification;

  static String tips = '/tips';
  static String gettips() => tips;

  static String notificationview = '/notificationview';
  static String getnotificationview() => notificationview;

  static String mapview = '/mapview';
  static String getmapview() => mapview;

  static String chatlist = '/chatlist';
  static String getchatlist() => chatlist;

  static String chatpage = '/chatpage';
  static String getchatpage() => chatpage;

  static String termsandprivacy = '/termsandprivacy';
  static String gettermsandprivacy() => termsandprivacy;

  static String setting = '/setting';
  static String getsetting() => setting;

  static String useredit = '/useredit';
  static String getuseredit() => useredit;

  static String logout = '/logout';
  static String getlogout() => logout;

  List<GetPage> appRouters = [
    GetPage(
      name: splash,
      page: () => Splash(),
    ),
    GetPage(
      name: welcome,
      page: () => Welcome(),
    ),
    GetPage(
      name: mobile,
      page: () => MobileNumber(),
    ),
    GetPage(
      name: otp,
      page: () => OtpVerification(),
    ),
    GetPage(
      name: done,
      page: () => const Done(),
    ),
    GetPage(
      name: registration,
      page: () => Registration(),
    ),
    GetPage(
      name: bottombar,
      page: () => BottomBar(),
    ),
    GetPage(
      name: tipsview,
      page: () => TipsView(),
    ),
    GetPage(
      name: post,
      page: () => Post(),
    ),
    GetPage(
      name: addpost,
      page: () => Addpost(),
    ),
    GetPage(
      name: postview,
      page: () => PostView(),
    ),
    GetPage(
      name: certification,
      page: () => Certification(),
    ),
    GetPage(
      name: certificationview,
      page: () => CertificationView(),
    ),
    GetPage(
      name: notification,
      page: () => Notification(),
    ),
    GetPage(
      name: tips,
      page: () => Tips(),
    ),
    GetPage(
      name: notificationview,
      page: () => NotificationView(),
    ),
    GetPage(
      name: mapview,
      page: () => ViewMap(),
    ),
    GetPage(
      name: chatlist,
      page: () => ChatList(),
    ),
    GetPage(
      name: chatpage,
      page: () => ChatPage(),
    ),
    GetPage(
      name: termsandprivacy,
      page: () => TermsandPrivacy(),
    ),
    GetPage(
      name: setting,
      page: () => Settings(),
    ),
    GetPage(
      name: useredit,
      page: () => UserDetailEdit(),
    ),
    GetPage(
      name: logout,
      page: () => Logout(),
    ),
  ];
}
