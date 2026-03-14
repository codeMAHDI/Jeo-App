// ignore_for_file: prefer_const_constructors
import 'package:get/get.dart';
import '../../view/screens/authentication/forgot_password/forgot_pass_screen.dart';
import '../../view/screens/authentication/login/login_screen.dart';
import '../../view/screens/authentication/register/registration_screen.dart';
import '../../view/screens/authentication/update_password/set_new_password.dart';
import '../../view/screens/authentication/verify_otp/verify_otp_screen.dart';
import '../../view/screens/featured_screen/featured_details_screen.dart';
import '../../view/screens/featured_screen/featured_screen.dart';
import '../../view/screens/home_screen/create_post_screen.dart';
import '../../view/screens/home_screen/home_screen.dart';
import '../../view/screens/home_screen/notification_screen.dart';
import '../../view/screens/network_screen/create_network_screen.dart';
import '../../view/screens/profile_screen/change_password_screen.dart';
import '../../view/screens/profile_screen/edit_profile_screen.dart';
import '../../view/screens/profile_screen/help_support_screen.dart';
import '../../view/screens/profile_screen/my_listings_screen.dart';
import '../../view/screens/profile_screen/my_profile_screen.dart';
import '../../view/screens/profile_screen/privacy_screen.dart';
import '../../view/screens/profile_screen/terms_screen.dart';
import '../../view/screens/splash_screen/splash_screen.dart';
class AppRoutes {

  ///===========================Authentication Part=========================
  static const String splashScreen = "/SplashScreen";
  static const String onboardingScreen = "/OnboardingScreen";
  static const String loginScreen = "/LoginScreen";
  static const String homeScreen = "/HomeScreen";
  static const String createPostScreen = "/CreatePostScreen";
  static const String featuredScreen = "/FeaturedScreen";
  static const String featuredDetailsScreen = "/FeaturedDetailsScreen";
  static const String changePasswordScreen = "/ChangePasswordScreen";
  static const String termsScreen = "/TermsScreen";
  static const String privacyScreen = "/PrivacyScreen";
  static const String aboutUsScreen = "/AboutUsScreen";
  static const String myProfileScreen = "/MyProfileScreen";
  static const String helpSupportScreen = "/HelpSupportScreen";



  static const String servicesScreen = "/ServicesScreen";
  static const String selectDateTimeScreen = "/SelectDateTimeScreen";
  static const String personalDetailsScreen = "/PersonalDetailsScreen";
  static const String bookingConfirmedScreen = "/BookingConfirmedScreen";
  static const String editProfileScreen = "/EditProfileScreen";
  static const String contactUsScreen = "/ContactUsScreen";
  static const String registrationScreen = "/RegistrationScreen";
  static const String forgotPassScreen = "/ForgotPassScreen";
  static const String verifyOtpScreen = "/VerifyOtpScreen";
  static const String setNewPassword = "/SetNewPassword";
  static const String notificationScreen = "/NotificationScreen";
  static const String createNetworkScreen = "/CreateNetworkScreen";
  static const String myListingsScreen = "/MyListingsScreen";





  static List<GetPage> routes = [
    ///===========================Authentication Part===========================
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: loginScreen, page: () => LoginScreen()),
    GetPage(name: registrationScreen, page: () => RegistrationScreen()),
    GetPage(name: verifyOtpScreen, page: () => VerifyOtpScreen()),
    GetPage(name: forgotPassScreen, page: () => ForgotPassScreen()),
    GetPage(name: setNewPassword, page: () => SetNewPassword()),
    GetPage(name: homeScreen, page: () => HomeScreen()),
    GetPage(name: createPostScreen, page: () => CreatePostScreen()),
    GetPage(name: featuredScreen, page: () => FeaturedScreen()),
    GetPage(name: featuredDetailsScreen, page: () => FeaturedDetailsScreen()),
    GetPage(name: editProfileScreen, page: () => EditProfileScreen()),
    GetPage(name: changePasswordScreen, page: () => ChangePasswordScreen()),
    GetPage(name: termsScreen, page: () => TermsScreen()),
    GetPage(name: privacyScreen, page: () => PrivacyScreen()),
    GetPage(name: myProfileScreen, page: () => MyProfileScreen()),
    GetPage(name: helpSupportScreen, page: () => HelpSupportScreen()),
    GetPage(name: notificationScreen, page: () => NotificationScreen()),
    GetPage(name: createNetworkScreen, page: () => CreateNetworkScreen()),
    GetPage(name: myListingsScreen, page: () => MyListingsScreen()),


  ];
}
