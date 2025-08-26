# Certificate Preview Functionality

## Overview
The Industry Professionals module now supports certificate previews instead of just displaying certificate names or links. Users can upload certificate images and view them as thumbnails with the ability to tap for full-size viewing.

## Changes Made

### 1. Model Updates (`industry_professional_model.dart`)
- Added new field `certificateUrls: List<String>?` to store certificate image URLs
- Updated `fromJson()`, `toJson()`, and `copyWith()` methods to handle the new field
- Maintained backward compatibility with existing `certifications` field

### 2. UI Updates (`industry_professionals_main_page.dart`)
- Modified the certifications ListView to show certificate previews
- Added thumbnail display with 60x60 pixel preview images
- Implemented tap-to-view functionality for full-size certificate images
- Added fallback to original certification names if no certificate URLs are available
- Used `CachedNetworkImage` for efficient image loading and caching

### 3. Controller Updates (`create_professional_account_controller.dart`)
- Updated `updateProfessionalProfile()` method to use the new `certificateUrls` field
- Certificate URLs are now stored in `certificateUrls` instead of `certifications`
- `certifications` field is kept empty for future use (can store certificate names)

## Features

### Certificate Preview Display
- Shows certificate thumbnails in a card layout
- Displays certificate name as title
- Shows "Tap to view full size" subtitle
- Rounded corners with border for better visual appeal

### Full-Size Viewing
- Tap any certificate thumbnail to view full-size image
- Modal dialog with AppBar for easy navigation
- Close button to return to the list
- Proper error handling for failed image loads

### Fallback Support
- If no certificate URLs are available, falls back to showing certification names with icons
- Maintains backward compatibility with existing data
- Graceful handling of missing or invalid data

## Usage

### For Developers
1. When creating a professional account, certificate images are uploaded to Firebase Storage
2. Certificate URLs are stored in the `certificateUrls` field
3. The UI automatically detects and displays certificate previews when URLs are available

### For Users
1. Upload certificate images during professional account creation
2. View certificate thumbnails in the professional profile
3. Tap thumbnails to view full-size certificate images
4. Navigate back using the close button

## Technical Details

### Image Storage
- Certificates are stored in Firebase Storage under `certificates/` folder
- File naming: `{userUID}_{timestamp}.jpg`
- Image quality: 85%
- Max dimensions: 1920x1080

### Image Loading
- Uses `CachedNetworkImage` for efficient loading and caching
- Placeholder shows loading indicator while images load
- Error widget shows error icon for failed loads
- Automatic retry on network issues

### Performance
- Thumbnails are 60x60 pixels for fast loading
- Images are cached locally for better performance
- Lazy loading in ListView for smooth scrolling 