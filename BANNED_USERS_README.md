# Banned Users Management

This module provides functionality to manage banned users in a nook. It includes a controller, binding, and view for listing banned users and removing their bans.

## Files Created

### 1. Controller
- **File**: `lib/module/social media admin/controller/banned_users_controller.dart`
- **Purpose**: Manages the business logic for banned users operations
- **Features**:
  - Load banned users for a specific nook
  - Remove ban for a specific user
  - Refresh banned users list
  - Handle loading states and error messages

### 2. Binding
- **File**: `lib/module/social media admin/bindings/banned_users_binding.dart`
- **Purpose**: Handles dependency injection for the banned users controller

### 3. View
- **File**: `lib/module/social media admin/banned users/view/banned_user_listing_main_page.dart`
- **Purpose**: UI for displaying banned users and managing bans
- **Features**:
  - Display user profile information (name, profession, email)
  - Show user profile images
  - Remove ban functionality with confirmation dialog
  - Loading states and empty state handling
  - Pull-to-refresh functionality

## Usage

### Navigation
To navigate to the banned users page, use:

```dart
Get.to(
  () => BannedUserListingMainPage(
    nookId: 'your_nook_id',
    nookName: 'Your Nook Name',
  ),
);
```

### Adding to Routes (Optional)
If you want to add this to your app routes, add the following to `lib/routes/app_routes.dart`:

```dart
static const String bannedUsersPage = '/banned_users_page';
```

And in `lib/routes/app_pages.dart`:

```dart
GetPage(
  name: AppRoutes.bannedUsersPage,
  page: () => BannedUserListingMainPage(
    nookId: Get.parameters['nookId'] ?? '',
    nookName: Get.parameters['nookName'] ?? '',
  ),
  binding: BannedUsersBinding(),
),
```

Then navigate using:

```dart
Get.toNamed(
  AppRoutes.bannedUsersPage,
  parameters: {
    'nookId': 'your_nook_id',
    'nookName': 'Your Nook Name',
  },
);
```

## Dependencies

The module depends on:
- `UserProfileController` - For loading user profile data
- `NookModel` - For accessing nook data and banned users list
- `UserProfileModel` - For user data structure
- Firebase Firestore - For database operations

## Features

1. **Load Banned Users**: Fetches the banned users list from the nook and loads their profile information
2. **Display User Information**: Shows user name, profession, email, and profile image
3. **Remove Ban**: Allows administrators to remove bans with confirmation
4. **Real-time Updates**: Updates the UI immediately when a ban is removed
5. **Error Handling**: Shows appropriate error messages for failed operations
6. **Loading States**: Displays loading indicators during operations
7. **Empty State**: Shows a friendly message when no banned users exist

## Data Flow

1. **Initialization**: The page receives `nookId` and `nookName` parameters
2. **Load Nook Data**: Fetches the nook document to get the `bannedUserList`
3. **Load User Profiles**: For each banned user ID, loads the user profile using `UserProfileController.loadSelectedUserProfile()`
4. **Display**: Shows the list of banned users with their information
5. **Remove Ban**: When "Remove Ban" is clicked:
   - Shows confirmation dialog
   - Updates the nook document to remove the user from `bannedUserList`
   - Updates local state
   - Shows success/error message

## Styling

The UI uses the app's color constants:
- `ColorConstant.nookBlue` - Primary color for buttons and app bar
- `ColorConstant.watermelonRed` - Color for banned status indicator
- `ColorConstant.lightSilver` - Background color for profile images

## Error Handling

The module handles various error scenarios:
- Network errors when loading data
- Missing user profiles
- Failed ban removal operations
- Invalid nook data

All errors are logged and appropriate user-friendly messages are displayed. 