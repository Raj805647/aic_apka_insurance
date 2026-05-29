import 'package:flutter_projects/auth/views/onboarding/onboarding_screen.dart';
import 'package:flutter_projects/auth/views/signup/signup_screen.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:flutter_projects/views/bottom_navigation/bottom_navigation_screen.dart';
import 'package:flutter_projects/views/buy/buy_screen.dart';
import 'package:flutter_projects/views/compare/compare_screen.dart';
import 'package:flutter_projects/views/my_policies/my_policies_screen.dart';
import 'package:flutter_projects/views/payment_waiting_receipt/payment_waiting_receipt_screen.dart';
import 'package:flutter_projects/views/profile/profile_screen.dart';
import 'package:get/get.dart';

import '../auth/views/login/login_screen.dart';
import '../auth/views/splash/splash_screen.dart';
import '../binding.dart';
import '../views/claim_policy/claim_policy_screen.dart';
import '../views/edit_profile/edit_profile_screen.dart';
import '../views/help_FAQs/help_FAQs_screen.dart';
import '../views/home/home_screen.dart';
import '../views/kyc_verification/kyc_verification_screen.dart';
import '../views/notification/notification_screen.dart';
import '../views/payment_method/payment_method_screen.dart';
import '../views/plan_details/plan_details_screen.dart';

class AppRoutes {
  static List<GetPage> appRoutes = [
    GetPage(
      name: RouteNames.splashScreen,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: RouteNames.onboardingScreen,
      page: () => OnboardingScreen(),
      binding: OnboardingBinding(),
    ),

    GetPage(
      name: RouteNames.loginScreen,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),

    GetPage(
      name: RouteNames.singUpScreen,
      page: () => SignUpScreen(),
      binding: SignUpBinding(),
    ),

    GetPage(
      name: RouteNames.bottomNavigationScreen,
      page: () => BottomNavigationScreen(),
      binding: BottomNavigationBinding(),
    ),

    GetPage(
      name: RouteNames.homeScreen,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: RouteNames.buyScreen,
      page: () => BuyScreen(),
      binding: BuyBinding(),
    ),

    GetPage(
      name: RouteNames.compareScreen,
      page: () => CompareScreen(),
      binding: CompareBinding(),
    ),

    GetPage(
      name: RouteNames.myPoliciesScreen,
      page: () => MyPoliciesScreen(),
      binding: MyPoliciesBinding(),
    ),

    GetPage(
      name: RouteNames.profileScreen,
      page: () => ProfileScreen(),
      binding: ProfileBinding(),
    ),

    GetPage(
      name: RouteNames.planDetailsScreen,
      page: () => PlanDetailsScreen(),
      binding: PlanDetailsBinding(),
    ),

    GetPage(
      name: RouteNames.paymentMethodScreen,
      page: () => PaymentMethodScreen(),
      binding: PaymentMethodBinding(),
    ),

    GetPage(
      name: RouteNames.paymentWaitingReceiptScreen,
      page: () => PaymentWaitingReceiptScreen(),
      binding: PaymentWaitingReceiptBinding(),
    ),

    GetPage(
      name: RouteNames.paymentPolicyIssueScreen,
      page: () => PaymentPolicyIssueScreen(),
      binding: PaymentPolicyIssueBinding(),
    ),

    GetPage(
      name: RouteNames.claimPolicyScreen,
      page: () => ClaimPolicyScreen(),
      binding: ClaimPolicyBinding(),
    ),

    GetPage(
      name: RouteNames.editProfileScreen,
      page: () => EditProfileScreen(),
      binding: EditProfileBinding(),
    ),

    GetPage(
      name: RouteNames.kycVerificationScreen,
      page: () => KycVerificationScreen(),
      binding: KycVerificationBinding(),
    ),

    GetPage(
      name: RouteNames.notificationScreen,
      page: () => NotificationScreen(),
      binding: NotificationBinding(),
    ),

    GetPage(
      name: RouteNames.helpFAQsScreen,
      page: () => HelpFAQsScreen(),
      binding: HelpFAQsBinding(),
    ),
  ];
}
