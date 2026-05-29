import 'package:base_module/base/base_binding.dart';
import 'package:flutter_projects/auth/views/onboarding/onboarding_controller.dart';
import 'package:flutter_projects/auth/views/signup/signup_controller.dart';
import 'package:flutter_projects/views/bottom_navigation/bottom_navigation_controller.dart';
import 'package:flutter_projects/views/buy/buy_controller.dart';
import 'package:flutter_projects/views/claim_policy/claim_policy_controller.dart';
import 'package:flutter_projects/views/compare/compare_controller.dart';
import 'package:flutter_projects/views/edit_profile/edit_profile_controller.dart';
import 'package:flutter_projects/views/help_FAQs/help_FAQs_controller.dart';
import 'package:flutter_projects/views/home/home_controller.dart';
import 'package:flutter_projects/views/kyc_verification/kyc_verification_controller.dart';
import 'package:flutter_projects/views/my_policies/my_policies_controller.dart';
import 'package:flutter_projects/views/notification/notification_controller.dart';
import 'package:flutter_projects/views/payment_method/payment_method_controller.dart';
import 'package:flutter_projects/views/payment_waiting_receipt/payment_waiting_receipt_controller.dart';
import 'package:flutter_projects/views/plan_details/plan_details_controller.dart';
import 'package:flutter_projects/views/profile/profile_controller.dart';

import 'auth/views/login/login_controller.dart';
import 'auth/views/splash/splash_controller.dart';

class SplashBinding extends BaseBinding<SplashController> {
  @override
  SplashController createController() {
    return SplashController();
  }
}

class OnboardingBinding extends BaseBinding<OnboardingController> {
  @override
  OnboardingController createController() {
    return OnboardingController();
  }
}

class LoginBinding extends BaseBinding<LoginController> {
  @override
  LoginController createController() {
    return LoginController();
  }
}

class SignUpBinding extends BaseBinding<SignUpController> {
  @override
  SignUpController createController() {
    return SignUpController();
  }
}

class BottomNavigationBinding extends BaseBinding<BottomNavigationController> {
  @override
  BottomNavigationController createController() {
    return BottomNavigationController();
  }
}

class HomeBinding extends BaseBinding<HomeController> {
  @override
  HomeController createController() {
    return HomeController();
  }
}

class BuyBinding extends BaseBinding<BuyController> {
  @override
  BuyController createController() {
    return BuyController();
  }
}

class CompareBinding extends BaseBinding<CompareController> {
  @override
  CompareController createController() {
    return CompareController();
  }
}

class MyPoliciesBinding extends BaseBinding<MyPoliciesController> {
  @override
  MyPoliciesController createController() {
    return MyPoliciesController();
  }
}

class ProfileBinding extends BaseBinding<ProfileController> {
  @override
  ProfileController createController() {
    return ProfileController();
  }
}

class PlanDetailsBinding extends BaseBinding<PlanDetailsController> {
  @override
  PlanDetailsController createController() {
    return PlanDetailsController();
  }
}

class PaymentMethodBinding extends BaseBinding<PaymentMethodController> {
  @override
  PaymentMethodController createController() {
    return PaymentMethodController();
  }
}

class PaymentWaitingReceiptBinding extends BaseBinding<PaymentWaitingReceiptController> {
  @override
  PaymentWaitingReceiptController createController() {
    return PaymentWaitingReceiptController();
  }
}

class PaymentPolicyIssueBinding extends BaseBinding<PaymentWaitingReceiptController> {
  @override
  PaymentWaitingReceiptController createController() {
    return PaymentWaitingReceiptController();
  }
}

class ClaimPolicyBinding extends BaseBinding<ClaimPolicyController> {
  @override
  ClaimPolicyController createController() {
    return ClaimPolicyController();
  }
}

class EditProfileBinding extends BaseBinding<EditProfileController> {
  @override
  EditProfileController createController() {
    return EditProfileController();
  }
}

class KycVerificationBinding extends BaseBinding<KycVerificationController> {
  @override
  KycVerificationController createController() {
    return KycVerificationController();
  }
}

class NotificationBinding extends BaseBinding<NotificationController> {
  @override
  NotificationController createController() {
    return NotificationController();
  }
}

class HelpFAQsBinding extends BaseBinding<HelpFAQsController> {
  @override
  HelpFAQsController createController() {
    return HelpFAQsController();
  }
}
