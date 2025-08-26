// lib/routes/app_routes.dart

abstract class AppRoutes {
  //authentication page
  static const initial = '/';
  static const login = '/login';
  //user on boarading process pages
  static const userNameFormPage = '/user_name_form_page';
  static const userMobileNumberFormPage = '/user_mobile_number_form_page';
  static const userProfilePictureFormPage = '/user_profile_picture_form_page';
  //user dashboard
  static const userDashBoard = '/user_dashboard';
  //user nook creation page
  static const userNookCreationPage = '/user_nook_creation_page';
  //user nook Home page bottom navigation
  static const nookBottomNavigationPage = '/nook_bottom_navigation_page';
  static const nookHomePage = '/nook_home_page';
  static const reportPostPage = "/report_post_page";
  static const communityPostReportPage = "/community_post_report_page";
  static const socialFeedsUploadPage = '/social_feeds_upload_page';
  static const nookReelsMainPage = '/nook_reels_main_page';
  static const nookCommunityMainPage = '/nook_community_main_page';
  static const String nookNewsPage = '/nook_news_page';
  static const String peoplesNookPage = "/peoples_nook_page";
  static const String industryProfessionalsPage =
      "/industry_professionals_page";

  ///community administrator
  ///

  static const String administratorDashboard = '/administrator_dashboard';

  ///event creation module admin
  static const String administratorEventPreviewPage =
      '/administrator_event_preview_page';
  static const String administratorEventDashboard =
      '/administrator_event_dashboard';
  ////create event form page 1
  static const String administratorCreateEventNameFormPage =
      '/administrator_create_event_name_form_page';
  ////create event form page 2
  static const String administratorCreateEventDateTimeFormPage =
      '/administrator_create_event_date_time_form_page';
  ////create event form page 3
  static const String administratorCreateEventAdditionalInformationPage =
      '/administrator_create_event_additional_informatiion_page';
  ////create event form page 4(final page)
  static const String administratorCreateEventFinalPage =
      '/administrator_create_event_final_page';

  ///Workshop creation module admin
  ///
  static const String adminWorkshopPreviewPage =
      '/administrator_wokshop_preview_page';
  static const String administratorWorkshopDashboad =
      '/administrator_workshop_dashboard';
  ////create workshop form page 1
  static const String administratorCreateWorkshopNameFormPage =
      '/administrator_create_workshop_name_form_page';
  ////create workshop form page 2
  static const String administratorCreateWorkshopDateTimeFormPage =
      '/administrator_create_event_date_time_form_page';
  ////create workshop form page 3
  static const String administratorCreateWorkshopAdditionalInformationPage =
      '/administrator_create_workshop_additional_informatiion_page';
  ////create workshop form page 4(final page)
  static const String administratorCreateWorkshopFinalPage =
      '/administrator_create_workshop_final_page';

  ///Meetings creation module admin
  ///
  static const String adminMeetingsPreviewPage =
      '/administrator_wokshop_preview_page';
  static const String administratorMeetingsDashboard =
      '/administrator_meetings_dashboard';
  ////create meetings form page 1
  static const String administratorCreateMeetingsNameFormPage =
      '/administrator_create_meetings_name_form_page';
  ////create meetings form page 2
  static const String administratorCreateMeetingsDateTimeFormPage =
      '/administrator_create_meetings_date_time_form_page';
  ////create meetings form page 3
  static const String administratorCreateMeetingsAdditionalInformationPage =
      '/administrator_create_meetings_additional_informatiion_page';
  ////create meetings form page 4(final page)
  static const String administratorCreateMeetingsFinalPage =
      '/administrator_create_meetings_final_page';

  ///Professional Management module admin
  ///
  static const String administratorProfessionalManagementPage =
      '/administrator_professional_management_page';
  static const String administratorPendingProfessionalRequestsPage =
      '/administrator_pending_professional_requests_page';

  ///Community Post Reports Management
  ///
  static const String administratorCommunityPostReportsPage =
      '/administrator_community_post_reports_page';
  static const String administratorCommunityPostReportPreviewPage =
      '/administrator_community_post_report_preview_page';

  ///Booking History Management
  ///
  static const String administratorBookingHistoryPage =
      '/administrator_booking_history_page';
}
