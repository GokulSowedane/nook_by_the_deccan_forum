# Community Post Reports Management System

## Overview

This system allows users to report community posts that violate community guidelines, and provides administrators with tools to review and take action on these reports.

## Features

### For Users
- Report community posts with specific reasons
- Provide additional details about the report
- Track report status

### For Administrators
- View all reported posts in a centralized dashboard
- Filter reports by status and reason
- Take actions on reported posts:
  - Warn the user
  - Delete the post
  - Ban the user
  - Take no action
- Add admin notes to reports
- View statistics (total reports, pending reports)

## File Structure

```
lib/
├── data/models/community_post_model/
│   └── post_report_model.dart                    # Data model for post reports
├── module/nook_home/administrator/community_management/community_page_admin_management/
│   ├── bindings/
│   │   └── community_post_reports_binding.dart   # Dependency injection
│   ├── controller/
│   │   └── community_post_reports_controller.dart # Business logic
│   └── view/
│       ├── community_post_reports_page.dart      # Main reports management UI
│       └── community_page_admin_management_main_page.dart # Updated admin dashboard
└── routes/
    ├── app_routes.dart                           # Route definitions
    └── app_pages.dart                            # Route configurations
```

## Data Model

### PostReportModel
- `id`: Unique report identifier
- `userId`: ID of the user who reported
- `reporterName`: Name of the reporter
- `reporterImage`: Profile image of the reporter
- `postId`: ID of the reported post
- `postContent`: Content of the reported post
- `postAuthorName`: Name of the post author
- `postAuthorId`: ID of the post author
- `reason`: Reason for the report
- `additionalInfo`: Additional details provided by reporter
- `status`: Report status ('pending', 'reviewed', 'resolved', 'dismissed')
- `adminAction`: Action taken by admin ('warn_user', 'delete_post', 'ban_user', 'no_action')
- `adminNotes`: Notes added by admin
- `reportedAt`: When the report was submitted
- `reviewedAt`: When the report was reviewed
- `reviewedBy`: Name of the admin who reviewed

## Database Structure

Reports are stored in Firestore under:
```
nook/{nookId}/ReportedPosts/{reportId}
```

## Usage

### For Users
1. Navigate to a community post
2. Tap the three-dot menu
3. Select "Report"
4. Choose a reason for reporting
5. Add additional details (optional)
6. Submit the report

### For Administrators
1. Navigate to Community Management
2. Tap "Post Reports"
3. View and filter reports
4. Take appropriate actions on pending reports

## Routes

- `/administrator_community_post_reports_page` - Main reports management page

## Dependencies

- GetX for state management and routing
- Firebase Firestore for data storage
- Flutter Material Design for UI components

## Future Enhancements

- Email notifications for new reports
- Bulk actions on reports
- Report analytics and trends
- Automated content moderation
- User appeal system
- Report history for users 