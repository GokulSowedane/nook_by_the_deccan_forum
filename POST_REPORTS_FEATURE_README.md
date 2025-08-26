# Post Reports Management Feature

This feature allows administrators to view and manage social media post reports submitted by users in the community.

## Features

### 1. Post Reports List Page (`PostReportsListPage`)
- **Location**: `lib/module/social media admin/view/post_reports_list_page.dart`
- **Purpose**: Displays all reported posts with filtering capabilities
- **Features**:
  - View all reported posts in a card-based layout
  - Filter reports by status (All, Pending, Reviewed, Resolved, Dismissed)
  - Shows reporter information, post content preview, and report reason
  - Navigate to detailed view for each report

### 2. Post Report Detail Page (`PostReportDetailPage`)
- **Location**: `lib/module/social media admin/view/post_report_detail_page.dart`
- **Purpose**: Detailed view of individual post reports with admin actions
- **Features**:
  - Complete report information display
  - Reporter and post author details
  - Full post content display
  - Admin action controls (status update, admin action, notes)
  - Real-time status updates

### 3. Post Reports Controller (`PostReportsController`)
- **Location**: `lib/module/social media admin/controller/post_reports_controller.dart`
- **Purpose**: Manages data and business logic for post reports
- **Features**:
  - Fetch reports from Firestore
  - Filter reports by status
  - Update report status and admin actions
  - Error handling and user feedback

### 4. Post Reports Binding (`PostReportsBinding`)
- **Location**: `lib/module/social media admin/bindings/post_reports_binding.dart`
- **Purpose**: Dependency injection for the post reports controller

## Data Structure

The feature uses the `PostReportModel` which includes:
- Report ID and metadata
- Reporter information (name, image, user ID)
- Post information (content, author, post ID)
- Report details (reason, additional info)
- Status tracking (pending, reviewed, resolved, dismissed)
- Admin actions (warn user, delete post, ban user)
- Timestamps (reported at, reviewed at)

## Firestore Collection Structure

```
nook/{nookID}/ReportedPosts/{reportID}
```

Each document contains:
- `id`: Report ID
- `userId`: Reporter's user ID
- `reporterName`: Reporter's display name
- `reporterImage`: Reporter's profile image URL
- `postId`: ID of the reported post
- `postContent`: Content of the reported post
- `postAuthorName`: Name of the post author
- `postAuthorId`: ID of the post author
- `reason`: Reason for the report
- `additionalInfo`: Additional information provided by reporter
- `status`: Current status (pending, reviewed, resolved, dismissed)
- `adminAction`: Admin action taken (warn_user, delete_post, ban_user, no_action)
- `adminNotes`: Notes from admin
- `reportedAt`: Timestamp when report was submitted
- `reviewedAt`: Timestamp when report was reviewed
- `reviewedBy`: ID of admin who reviewed the report

## Navigation Flow

1. **Social Media Management Main Page** → **Post Management Page**
2. **Post Management Page** → **Post Reports List Page**
3. **Post Reports List Page** → **Post Report Detail Page**

## Usage

### For Administrators

1. **Access Post Reports**:
   - Navigate to Social Media Management
   - Select "Post Management"
   - Click on "Post Reports"

2. **View and Filter Reports**:
   - Use status filters to view specific types of reports
   - Click on any report card to view details

3. **Take Admin Actions**:
   - Update report status
   - Select appropriate admin action
   - Add admin notes
   - Save changes

### Status Types

- **Pending**: New reports awaiting review
- **Reviewed**: Reports that have been examined
- **Resolved**: Reports that have been handled
- **Dismissed**: Reports that were found to be invalid

### Admin Actions

- **No Action**: No action required
- **Warn User**: Send warning to post author
- **Delete Post**: Remove the reported post
- **Ban User**: Ban the post author from the community

## Integration

The feature is integrated into the existing social media admin module and follows the established patterns:
- Uses GetX for state management
- Follows the existing UI design patterns
- Uses the app's color constants
- Implements proper error handling
- Provides user feedback through snackbars

## Future Enhancements

Potential improvements for the feature:
- Bulk actions for multiple reports
- Email notifications for report updates
- Advanced filtering and search
- Report analytics and statistics
- Automated content moderation
- Integration with external moderation services 