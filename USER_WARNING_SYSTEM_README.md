# User Warning System Implementation

This document describes the implementation of the user warning and banning system in the Nook application.

## Overview

The warning system allows community administrators to warn or ban users who violate community guidelines. The system provides visual feedback to users about their status and restricts certain actions based on their warning/ban status.

## Features

### 1. Warning Card
- **Location**: Displayed at the top of the nook home page
- **Trigger**: When a user is in the `warnedUserList` collection (first time only)
- **Design**: Red gradient card with warning icon and message
- **Actions**: 
  - Understand button (replaces View Guidelines)
  - Dismissible (can be shown again via app bar icon)
  - Uses SharedPreferences to show only once per user per nook

### 2. Banned User Scaffold
- **Location**: Full screen replacement when user is banned
- **Trigger**: When a user is in the `bannedUserList` collection
- **Design**: Full red scaffold with ban icon and message
- **Actions**: 
  - Contact Admin for Appeal button (opens email)
  - Go Back button
- **Non-dismissible**: Completely blocks access to nook content

### 3. App Bar Indicators
- **Warning Icon**: Red circle with warning icon for warned users
- **Ban Icon**: Dark red circle with block icon for banned users
- **Functionality**: Clicking shows the respective card or displays a snackbar

## Data Structure

The warning system uses the existing `NookModel` which contains:
- `warnedUserList`: List of user UIDs who have been warned
- `bannedUserList`: List of user UIDs who have been banned

## Implementation Details

### Controller (`NookDataHomeController`)
- `isUserWarned`: Observable boolean for warning status
- `isUserBanned`: Observable boolean for ban status
- `showWarningCard`: Observable boolean to control warning card visibility
- `canUserPerformActions`: Getter to check if user can perform actions
- `canUserPost`: Getter to check if user can post (not banned)
- `dismissWarningCard()`: Dismisses warning and saves state to SharedPreferences
- `showWarningCardAgain()`: Shows warning again and saves state
- `resetWarningState()`: Resets warning state for testing or unwarning

### Widgets
1. **UserWarningCard**: Displays warning message with action buttons
2. **BannedUserScaffold**: Full screen ban message with email functionality
3. **UserBannedCard**: Legacy ban card (still available)
4. **UserStatusTestWidget**: Test panel for development (optional)

### Integration Points
- **Nook Home Page**: Main integration point showing cards and indicators
- **Firebase Firestore**: Real-time updates from `nook-{nookId}` collection
- **User Authentication**: Uses Firebase Auth to identify current user

## Usage

### For Administrators
1. Add user UID to `warnedUserList` in Firestore to warn a user
2. Add user UID to `bannedUserList` in Firestore to ban a user
3. Remove user UID from respective list to lift warning/ban

### For Users
1. **Warned Users**: See warning card with guidelines and contact options
2. **Banned Users**: See ban card with appeal information
3. **Normal Users**: No special indicators or restrictions

## User Experience

### Warning Flow
1. User enters nook → System checks warning status and SharedPreferences
2. If warned and not shown before → Warning card appears at top of page
3. User clicks "Understand" or dismisses card → Card disappears and state is saved
4. Warning icon remains in app bar for persistent awareness
5. User can click warning icon → Card reappears (but won't show automatically again)

### Ban Flow
1. User enters nook → System checks ban status
2. If banned → Full banned scaffold appears (blocks all content)
3. User sees ban message with appeal options
4. User can contact admin via email or go back
5. No access to nook content until ban is lifted

## Technical Notes

- Uses GetX for state management
- Real-time updates via Firestore snapshots
- SharedPreferences for persistent warning state tracking
- Responsive design with gradient backgrounds
- Accessibility considerations with proper contrast and icons
- Modular widget design for easy maintenance

## Future Enhancements

1. **Warning Levels**: Different severity levels with different restrictions
2. **Temporary Bans**: Time-based bans with automatic expiration
3. **Warning History**: Track multiple warnings with timestamps
4. **Appeal System**: Formal appeal process with admin review
5. **Notification System**: Push notifications for warnings/bans
6. **Analytics**: Track warning/ban patterns and effectiveness

## Testing

Use the `UserStatusTestWidget` during development to test different user states:
- Toggle warning card visibility
- Check user status indicators
- Verify action restrictions

## Security Considerations

- Only administrators can modify warning/ban lists
- User status is checked on every page load
- No client-side bypass of restrictions
- Audit trail through Firestore history 