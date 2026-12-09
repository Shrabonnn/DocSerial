class RoutesName {
  // Every route needs its own string, or the app loops back to the wrong page.
  static const String splash_screen = '/';

  // Welcome
  static const String welcome_screen_1 = '/welcome_1';
  static const String welcome_screen_2 = '/welcome_2';
  static const String welcome_screen_3 = '/welcome_3';

  // Auth
  static const String login_screen = '/login';
  static const String create_account_screen = '/create_account';
  static const String first_profile_screen = '/first_profile';
  static const String add_family_member_screen = '/add_family_member';
  static const String profiles_ready_screen = '/profiles_ready';

  // Reset password
  static const String forgot_password_screen = '/forgot_password';
  static const String enter_code_screen = '/enter_code';
  static const String new_password_screen = '/new_password';
  static const String password_changed_screen = '/password_changed';

  // Main app (bottom nav)
  static const String home_screen = '/home';


  // Doctor
  static const String department_doctors_screen = '/department_doctors';
  static const String doctor_detail_screen = '/doctor_detail';
  // Booking
  static const String choose_patient_screen = '/choose_patient';
  static const String confirm_booking_screen = '/confirm_booking';
  static const String booking_confirmed_screen = '/booking_confirmed';
  // My bookings
  static const String booking_detail_screen = '/booking_detail';
  static const String reschedule_screen = '/reschedule';

  // Visit day
  static const String live_queue_screen = '/live_queue';
  static const String your_turn_screen = '/your_turn';

  // Notification
  static const String notifications_screen = '/notifications';



  // account
  static const String past_visits_screen = '/past_visits';
  static const String edit_family_member_screen = '/edit_family_member';
  static const String delete_account_screen = '/delete_account';

















  // Admin

  // Admin
  static const String admin_home_screen = '/admin_home';

  static const String queue_control_screen = '/queue_control';
  static const String edit_doctor_screen = '/edit_doctor';
  static const String add_doctor_screen = '/add_doctor';
  static const String weekly_schedule_screen = '/weekly_schedule';
  static const String queue_rules_screen = '/queue_rules';

  static const String admin_profile_screen = '/admin_profile';
  static const String staff_screen = '/staff';
  static const String staff_member_screen = '/staff_member';
  static const String invitation_waiting_screen = '/invitation_waiting';
  static const String invitation_accepted_screen = '/invitation_accepted';
  static const String invitation_expired_screen = '/invitation_expired';
}