// lib/routes/app_pages.dart
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/auth/view/auth_page.dart';
import 'package:nook_by_the_deccan_forum/module/login/bindings/login_binding.dart';
import 'package:nook_by_the_deccan_forum/module/login/views/login_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/booking_histroy_admin/bindings/admin_booking_history_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/booking_histroy_admin/view/admin_booking_history_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/community_page_admin_management/bindings/community_post_reports_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/community_page_admin_management/view/community_page_admin_management_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/professional_management/bindings/professional_management_admin_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/professional_management/view/pending_professional_requests_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/professional_management/view/profesional_management_admin_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/bindings/create_event_page_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/view/create_event_final_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/event_management/view/create_new_event_name_form_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/bindings/admin_meetings_management_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/bindings/create_meeting_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/view/administrator_meetings_management_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/view/create_meetings_additional_information_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/view/create_meetings_date_time_form_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/view/create_meetings_final_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/meeting_management/view/create_meetings_name_form_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/bindings/admin_workshop_management_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/bindings/create_workshop_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/view/administrator_workshop_management_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/view/create_new_workshop_name_form_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/view/create_workshop_additional_information_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/view/create_workshop_date_time_form_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/view/create_workshop_final_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/bindings/nook_bottom_navigation_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/bindings/nook_home_page_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/bindings/nook_reels_page_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/bindings/social_feeds_upload_page_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_bottom_navigation_bar.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_home_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/news/bindings/nook_news_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/news/view/nook_news_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/community_home/bindings/nook_community_home_page_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/community_home/view/nook_community_home_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/bindings/industry_professional_management_binding.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/view/industry_professionals_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/peoples/view/nook_people_list_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/reels/view/nook_reels_main_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/view/social_feeds_upload_page.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/bindings/user_dashboard_binding.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/bindings/user_nook_creation_binding.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/view/user_dashbord_page.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/view/user_nook_creation_page.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/mobile_number_form/binding/user_mobile_number_form_binding.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/mobile_number_form/view/user_mobile_number_form_page.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/user_name_form/bindings/user_name_binding.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/user_name_form/view/user_name_form_page.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/user_profile_picture_form/bindings/user_profile_picture_form_binding.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/user_profile_picture_form/views/user_profile_picture_form_page.dart';

import '../module/nook_home/administrator/event_management/bindings/admin_event_management_binding.dart';
import '../module/nook_home/administrator/event_management/view/administrator_event_management_main_page.dart';
import '../module/nook_home/administrator/event_management/view/create_event_additional_information_page.dart';
import '../module/nook_home/administrator/event_management/view/create_event_date_time_form_page.dart';
import '../module/nook_home/peoples/bindings/nook_peoples_list_bindings.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    //authentication pages
    GetPage(name: AppRoutes.initial, page: () => const AuthPage()),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    //on boarding pages
    GetPage(
      name: AppRoutes.userNameFormPage,
      page: () => const UserNameFormPage(),
      binding: UserNameBinding(),
    ),
    GetPage(
      name: AppRoutes.userMobileNumberFormPage,
      page: () => UserMobileNumberFormPage(),
      binding: UserMobileNumberFormBinding(),
    ),
    GetPage(
      name: AppRoutes.userProfilePictureFormPage,
      page: () => const UserProfilePictureFormPage(),
      binding: UserProfilePictureFormBinding(),
    ),
    //user dashboard
    GetPage(
      name: AppRoutes.userDashBoard,
      page: () => UserDashbordPage(),
      binding: UserDashboardBinding(),
    ),

    GetPage(
      name: AppRoutes.userNookCreationPage,
      page: () => UserNookCreationPage(),
      binding: UserNookCreationBinding(),
    ),

    //nook home pages
    //1.nook bottom navigation bar
    GetPage(
      name: AppRoutes.nookBottomNavigationPage,
      page: () => NookBottomNavigationBar(),
      binding: NookBottomNavigationBinding(),
    ),
    //2.Nook home page
    GetPage(
      name: AppRoutes.nookHomePage,
      page: () => NookHomePage(),
      binding: NookHomePageBinding(),
    ),

    //2.1 nook social feeds upload page
    GetPage(
      name: AppRoutes.socialFeedsUploadPage,
      page: () => SocialFeedsUploadPage(),
      binding: SocialFeedsUploadPageBinding(),
    ),
    //3.Nook reel page
    GetPage(
      name: AppRoutes.nookReelsMainPage,
      page: () => NookReelsMainPage(),
      binding: NookReelsPageBinding(),
    ),
    // nook community page
    GetPage(
      name: AppRoutes.nookCommunityMainPage,
      page: () => NookCommunityHomePage(),
      binding: NookCommunityHomePageBinding(),
    ),
    // nook News page
    GetPage(
      name: AppRoutes.nookNewsPage,
      page: () => const NookNewsPage(),
      binding: NookNewsBinding(),
    ),
    // nook Peoples page
    GetPage(
      name: AppRoutes.peoplesNookPage,
      page: () => const NookPeopleListMainPage(),
      binding: NookPeoplesListBindings(),
    ),
    // Industry Professionals page
    GetPage(
      name: AppRoutes.industryProfessionalsPage,
      page: () => const IndustryProfessionalsMainPage(),
      binding: IndustryProfessionalManagementBinding(),
    ),

    ////
    ///
    ///administrator community
    ///
    ///
    /// administrator event
    ///
    // GetPage(
    //   name: AppRoutes.administratorEventPreviewPage,
    //   page: () => AdminEventPreviewPage(),
    GetPage(
      name: AppRoutes.administratorEventDashboard,
      page: () => AdministratorEventManagementMainPage(),
      binding: AdminEventManagementBinding(),
    ),

    GetPage(
      name: AppRoutes.administratorCreateEventNameFormPage,
      page: () => CreateNewEventNameFormPage(),
      binding: CreateEventPageBinding(),
    ),
    GetPage(
      name: AppRoutes.administratorCreateEventDateTimeFormPage,
      page: () => CreateEventDateTimeFormPage(),
    ),
    GetPage(
      name: AppRoutes.administratorCreateEventAdditionalInformationPage,
      page: () => CreateEventAdditionalInformationPage(),
    ),
    GetPage(
      name: AppRoutes.administratorCreateEventFinalPage,
      page: () => CreateEventFinalPage(),
    ),

    /// administrator workshop
    ///
    //  GetPage(
    //     name: AppRoutes.administratorEventPreviewPage,
    //     page: () => AdminWorkshopPreviewPage(),),
    GetPage(
      name: AppRoutes.administratorWorkshopDashboad,
      page: () => AdministratorWorkshopManagementMainPage(),
      binding: AdminWorkshopManagementBinding(),
    ),

    GetPage(
      name: AppRoutes.administratorCreateWorkshopNameFormPage,
      page: () => CreateNewWorkshopNameFormPage(),
      binding: CreateWorkshopBinding(),
    ),
    GetPage(
      name: AppRoutes.administratorCreateWorkshopDateTimeFormPage,
      page: () => CreateWorkshopDateTimeFormPage(),
    ),
    GetPage(
      name: AppRoutes.administratorCreateWorkshopAdditionalInformationPage,
      page: () => CreateWorkshopAdditionalInformationPage(),
    ),
    GetPage(
      name: AppRoutes.administratorCreateWorkshopFinalPage,
      page: () => CreateWorkshopFinalPage(),
    ),

    /// administrator workshop
    ///
    //  GetPage(
    //     name: AppRoutes.administratorMeetingsPreviewPage,
    //     page: () => AdminWorkshopPreviewPage(),),
    GetPage(
      name: AppRoutes.administratorMeetingsDashboard,
      page: () => AdministratorMeetingsManagementMainPage(),
      binding: AdminMeetingsManagementBinding(),
    ),
    GetPage(
      name: AppRoutes.administratorCreateMeetingsNameFormPage,
      page: () => CreateMeetingsNameFormPage(),
      binding: CreateMeetingBinding(),
    ),
    GetPage(
      name: AppRoutes.administratorCreateMeetingsDateTimeFormPage,
      page: () => CreateMeetingDateTimeFormPage(),
    ),
    GetPage(
      name: AppRoutes.administratorCreateMeetingsAdditionalInformationPage,
      page: () => CreateMeetingsAdditionalInformationPage(),
    ),
    GetPage(
      name: AppRoutes.administratorCreateMeetingsFinalPage,
      page: () => CreateMeetingsFinalPage(),
    ),

    /// administrator professional management
    ///
    GetPage(
      name: AppRoutes.administratorProfessionalManagementPage,
      page: () => const ProfesionalManagementAdminMainPage(),
      binding: ProfessionalManagementAdminBinding(),
    ),
    GetPage(
      name: AppRoutes.administratorPendingProfessionalRequestsPage,
      page: () => const PendingProfessionalRequestsPage(),
      binding: ProfessionalManagementAdminBinding(),
    ),

    /// administrator community post reports
    ///
    GetPage(
      name: AppRoutes.administratorCommunityPostReportsPage,
      page: () => const CommunityPageAdminManagementMainPage(),
      binding: CommunityPostReportsBinding(),
    ),

    /// administrator booking history
    ///
    GetPage(
      name: AppRoutes.administratorBookingHistoryPage,
      page: () => const AdminBookingHistoryMainPage(),
      binding: AdminBookingHistoryBinding(),
    ),
  ];
}
