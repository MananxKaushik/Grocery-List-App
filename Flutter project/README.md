# Grocery List App 🛒

A Flutter grocery list app with Firebase Authentication and Cloud Firestore for real-time data synchronization.

## Features ✨

- **User Authentication**: Email/password login and registration
- **Real-time Updates**: StreamBuilder for live data synchronization
- **CRUD Operations**: Add, edit, mark as bought, and delete grocery items
- **User-specific Data**: Each user sees only their own grocery items
- **Clean UI**: Material Design with green accent theme
- **Responsive Design**: Works on both Android and iOS

## Screenshots 📱

The app includes three main screens:
- **LoginScreen**: User authentication with email/password
- **RegisterScreen**: New user account creation
- **HomeScreen**: Grocery list management with real-time updates

## Prerequisites 📋

Before running this app, make sure you have:

1. **Flutter SDK** (3.0 or later)
2. **Android Studio** or **VS Code** with Flutter extensions
3. **Firebase account** (free)
4. **Android emulator** or **physical device** for testing

## Firebase Setup Instructions 🔥

### Step 1: Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project" or "Add project"
3. Enter project name (e.g., "grocery-list-app")
4. Disable Google Analytics (optional for this project)
5. Click "Create project"

### Step 2: Add Android App to Firebase

1. In Firebase Console, click "Add app" and select Android
2. Enter package name: `com.example.grocery_list_app`
3. Enter app nickname: "Grocery List App"
4. Leave SHA-1 empty for now (can add later for release)
5. Click "Register app"
6. Download `google-services.json`
7. Place it in `android/app/` directory (replace the placeholder file)

### Step 3: Add iOS App to Firebase (Optional)

1. In Firebase Console, click "Add app" and select iOS
2. Enter bundle ID: `com.example.groceryListApp`
3. Enter app nickname: "Grocery List App iOS"
4. Click "Register app"
5. Download `GoogleService-Info.plist`
6. Place it in `ios/Runner/` directory (replace the placeholder file)

### Step 4: Configure Android

Add to `android/build.gradle` (project-level):

```gradle
buildscript {
    dependencies {
        // Add this line
        classpath 'com.google.gms:google-services:4.3.15'
    }
}
```

Add to `android/app/build.gradle`:

```gradle
// Add at the top
apply plugin: 'com.google.gms.google-services'

android {
    compileSdkVersion 34
    
    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
        // ... other configurations
    }
}
```

### Step 5: Enable Authentication

1. In Firebase Console, go to "Authentication"
2. Click "Get started"
3. Go to "Sign-in method" tab
4. Enable "Email/Password" provider
5. Click "Save"

### Step 6: Set up Firestore Database

1. In Firebase Console, go to "Firestore Database"
2. Click "Create database"
3. Choose "Start in test mode" (for development)
4. Select a location (choose closest to your users)
5. Click "Done"

### Step 7: Configure Firestore Security Rules

Replace the default rules with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow users to read/write only their own grocery items
    match /grocery_items/{userId}/items/{itemId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## Installation & Running 🚀

### Step 1: Clone and Setup

```bash
# Navigate to the project directory
cd "c:\Users\manan\Desktop\Flutter project"

# Get Flutter dependencies
flutter pub get

# Check Flutter setup
flutter doctor
```

### Step 2: Run the App

```bash
# For Android emulator/device
flutter run

# For iOS simulator (macOS only)
flutter run -d ios

# For web (if enabled)
flutter run -d web
```

### Step 3: Test the App

1. **Register a new account**:
   - Open the app
   - Tap "Sign Up" 
   - Enter email and password
   - Tap "Create Account"

2. **Add grocery items**:
   - Tap the "+" button
   - Enter item name
   - Tap "Add"

3. **Manage items**:
   - ✅ Tap checkbox to mark as bought
   - ✏️ Tap edit icon to rename
   - 🗑️ Tap delete icon to remove

4. **Test real-time sync**:
   - Open app on multiple devices with same account
   - Changes should appear instantly on all devices

## Project Structure 📁

```
lib/
├── main.dart                 # App entry point & Firebase initialization
├── models/
│   └── grocery_item.dart     # Data model for grocery items
└── screens/
    ├── login_screen.dart     # User authentication screen
    ├── register_screen.dart  # User registration screen
    └── home_screen.dart      # Main grocery list screen
```

## Dependencies 📦

- `firebase_core`: Firebase SDK initialization
- `firebase_auth`: User authentication
- `cloud_firestore`: Real-time database
- `flutter`: UI framework

## Troubleshooting 🔧

### Common Issues:

1. **"google-services.json not found"**
   - Ensure you downloaded the correct file from Firebase Console
   - Place it in `android/app/` directory

2. **"Firebase not initialized"**
   - Check that `Firebase.initializeApp()` is called in main()
   - Verify google-services.json is properly configured

3. **"Permission denied" in Firestore**
   - Check Firestore security rules
   - Ensure user is authenticated before accessing data

4. **Build errors**
   - Run `flutter clean` then `flutter pub get`
   - Check that all dependencies are properly added

### Debug Commands:

```bash
# Clean build cache
flutter clean

# Get dependencies
flutter pub get

# Check for issues
flutter doctor

# Run with verbose logging
flutter run --verbose
```

## Security Notes 🔒

- The app uses Firebase Authentication for secure user management
- Firestore security rules ensure users can only access their own data
- Passwords are handled securely by Firebase (never stored locally)
- For production, consider adding additional security measures

## Future Enhancements 🚀

Potential features to add:
- Categories for grocery items
- Shopping lists sharing between users
- Barcode scanning for items
- Price tracking
- Shopping reminders/notifications
- Dark mode support
- Offline support with local storage

## Support 💬

If you encounter any issues:
1. Check the troubleshooting section above
2. Verify your Firebase configuration
3. Check Flutter and Firebase documentation
4. Ensure all dependencies are up to date

## License 📄

This project is created for educational purposes. Feel free to use and modify as needed.

---

**Happy Shopping! 🛒✨**
