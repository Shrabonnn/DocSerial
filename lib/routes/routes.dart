import 'package:doctor_queue/routes/app_page_route.dart';
import 'package:doctor_queue/routes/routes_name.dart';
import 'package:doctor_queue/splash_screen.dart';
import 'package:doctor_queue/view/auth/add_family_member_screen.dart';
import 'package:doctor_queue/view/auth/create_account_screen.dart';
import 'package:doctor_queue/view/auth/first_profile_screen.dart';
import 'package:doctor_queue/view/auth/login_screen.dart';
import 'package:doctor_queue/view/auth/profiles_ready_screen.dart';
import 'package:doctor_queue/view/auth/reset_password/enter_code_screen.dart';
import 'package:doctor_queue/view/auth/reset_password/forgot_password_screen.dart';
import 'package:doctor_queue/view/auth/reset_password/new_password_screen.dart';
import 'package:doctor_queue/view/auth/reset_password/password_changed_screen.dart';
import 'package:doctor_queue/view/nav_bar/nav_bar_screen.dart';
import 'package:doctor_queue/view/welcome_screen/welcome_screen_1.dart';
import 'package:doctor_queue/view/welcome_screen/welcome_screen_2.dart';
import 'package:doctor_queue/view/welcome_screen/welcome_screen_3.dart';
import 'package:doctor_queue/view/bookings/booking_confirmed_screen.dart';
import 'package:doctor_queue/view/bookings/choose_patient_screen.dart';
import 'package:doctor_queue/view/bookings/confirm_booking_screen.dart';
import 'package:flutter/material.dart';
import 'package:doctor_queue/view/queue/live_queue_screen.dart';
import 'package:doctor_queue/view/queue/your_turn_screen.dart';
import '../view/admin/nav_bar/admin_nav_bar_screen.dart';
import '../view/doctors/department_doctors_screen.dart';
import '../view/doctors/doctor_detail_screen.dart';
import 'package:doctor_queue/view/bookings/booking_detail_screen.dart';
import 'package:doctor_queue/view/bookings/reschedule_screen.dart';
import 'package:doctor_queue/view/account/delete_account_screen.dart';
import 'package:doctor_queue/view/account/edit_family_member_screen.dart';
import 'package:doctor_queue/view/account/past_visits_screen.dart';
import '../view/notifications/notifications_screen.dart';
import 'package:doctor_queue/view/admin/manage/edit_doctor_screen.dart';
import 'package:doctor_queue/view/admin/manage/weekly_schedule_screen.dart';
import 'package:doctor_queue/view/admin/queue/queue_control_screen.dart';
import 'package:doctor_queue/view/admin/settings/queue_rules_screen.dart';

import 'package:doctor_queue/view/admin/staff/admin_profile_screen.dart';
import 'package:doctor_queue/view/admin/staff/staff_screen.dart';
import 'package:doctor_queue/view/admin/staff/staff_member_screen.dart';
import 'package:doctor_queue/view/account/invitation_waiting_screen.dart';
import 'package:doctor_queue/view/account/invitation_accepted_screen.dart';
import 'package:doctor_queue/view/account/invitation_expired_screen.dart';


class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    // Small helper so each case is one line.
    AppPageRoute go(Widget page, [AppTransition t = AppTransition.slide]) =>
        AppPageRoute(page: page, settings: settings, transition: t);

    switch (settings.name) {
      case RoutesName.splash_screen:
        return go(const SplashScreen(), AppTransition.none);

    // Welcome
      case RoutesName.welcome_screen_1:
        return go(const WelcomeScreen1(), AppTransition.fade); // after splash
      case RoutesName.welcome_screen_2:
        return go(const WelcomeScreen2());
      case RoutesName.welcome_screen_3:
        return go(const WelcomeScreen3());

    // Auth
      case RoutesName.login_screen:
        return go(const LoginScreen());
      case RoutesName.create_account_screen:
        return go(const CreateAccountScreen());
      case RoutesName.first_profile_screen:
        return go(const FirstProfileScreen(), AppTransition.fade); // new start after sign-up
      case RoutesName.add_family_member_screen:
        return go(const AddFamilyMemberScreen(), AppTransition.slideUp); // form
      case RoutesName.profiles_ready_screen:
        return go(const ProfilesReadyScreen(), AppTransition.scale); // done page

    // Reset password
      case RoutesName.forgot_password_screen:
        return go(const ForgotPasswordScreen());
      case RoutesName.enter_code_screen:
        return go(const EnterCodeScreen());
      case RoutesName.new_password_screen:
        return go(const NewPasswordScreen());
      case RoutesName.password_changed_screen:
        return go(const PasswordChangedScreen(), AppTransition.scale);


    // routes.dart — Department wise doctor
      case RoutesName.department_doctors_screen:
        return go(const DepartmentDoctorsScreen());
      case RoutesName.doctor_detail_screen:
        return go(const DoctorDetailScreen(), AppTransition.slideUp);

    // Booking
      case RoutesName.choose_patient_screen:
        return go(const ChoosePatientScreen());
      case RoutesName.confirm_booking_screen:
        return go(const ConfirmBookingScreen());
      case RoutesName.booking_confirmed_screen:
        return go(const BookingConfirmedScreen(), AppTransition.scale); // done page
    // My bookings
      case RoutesName.booking_detail_screen:
        return go(const BookingDetailScreen());
      case RoutesName.reschedule_screen:
        return go(const RescheduleScreen());


    // Visit day
      case RoutesName.live_queue_screen:
        return go(const LiveQueueScreen());
      case RoutesName.your_turn_screen:
        return go(const YourTurnScreen(), AppTransition.scale);

    // Notification
      case RoutesName.notifications_screen:
        return go(const NotificationsScreen());


      case RoutesName.past_visits_screen:
        return go(const PastVisitsScreen(), AppTransition.fade);
      case RoutesName.edit_family_member_screen:
        return go(const EditFamilyMemberScreen(), AppTransition.slideUp);
      case RoutesName.delete_account_screen:
        return go(const DeleteAccountScreen());

    // Main app — NEW
      case RoutesName.home_screen:
        return go(const NavBarScreen(), AppTransition.fade); // after login / setup

      //Admin
      case RoutesName.admin_home_screen:
        return go(const AdminNavBarScreen(), AppTransition.fade);

      case RoutesName.queue_control_screen:
        return go(const QueueControlScreen());
      case RoutesName.edit_doctor_screen:
        return go(const EditDoctorScreen());
      case RoutesName.add_doctor_screen:
        return go(const EditDoctorScreen(isNew: true));
      case RoutesName.weekly_schedule_screen:
        return go(const WeeklyScheduleScreen());
      case RoutesName.queue_rules_screen:
        return go(const QueueRulesScreen());

      case RoutesName.admin_profile_screen:
        return go(const AdminProfileScreen());
      case RoutesName.staff_screen:
        return go(const StaffScreen());
      case RoutesName.staff_member_screen:
        return go(const StaffMemberScreen());
      case RoutesName.invitation_waiting_screen:
        return go(const InvitationWaitingScreen(), AppTransition.fade);
      case RoutesName.invitation_accepted_screen:
        return go(const InvitationAcceptedScreen(), AppTransition.scale);
      case RoutesName.invitation_expired_screen:
        return go(const InvitationExpiredScreen(), AppTransition.scale);



      default:
      // Never return the splash here — that causes the reload loop.
        return go(Scaffold(body: Center(child: Text('No route: ${settings.name}'))));
    }
  }
}