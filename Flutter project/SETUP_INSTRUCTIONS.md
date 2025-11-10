# 🛒 Grocery List App - Local Storage Version

## 📋 Overview

This is a **Firebase-free** version of the Grocery List App that uses:
- **SQLite** for local data storage
- **SharedPreferences** for user authentication
- **No internet connection required** - works completely offline!

## 🚀 Quick Start Instructions

### **Step 1: Install Dependencies**

Open **PowerShell** or **Command Prompt** and run:

```powershell
# Navigate to project directory
cd "c:\Users\manan\Desktop\Flutter project"

# Install Flutter dependencies
flutter pub get
```

### **Step 2: Set Up Android Emulator** 📱

Since you need an Android device to run the app:

#### **Option A: Using Android Studio (Recommended)**
1. Open **Android Studio**
2. Go to **Tools** → **AVD Manager**
3. Click **"Create Virtual Device"**
4. Select **Pixel 7** or any modern device
5. Choose **API 34** (Android 14) or latest
6. Click **"Next"** → **"Finish"**
7. Click **▶️ Play** to start emulator

#### **Option B: Using Command Line**
```powershell
# Create AVD
avdmanager create avd -n "GroceryApp" -k "system-images;android-34;google_apis;x86_64"

# Start emulator
emulator -avd GroceryApp
```

### **Step 3: Run the App** 🏃‍♂️

```powershell
# Check available devices
flutter devices

# Run the app (make sure emulator is running)
flutter run
```

## 🎯 **Expected App Behavior**

### **First Launch:**
1. **Login Screen** appears
2. Click **"Sign Up"** to create account
3. Enter email and password
4. **Account created** → Automatically logged in
5. **Home Screen** opens with empty grocery list

### **App Features:**
- ✅ **Add Items**: Tap **+** button
- ✅ **Mark Bought**: Tap checkbox
- ✅ **Edit Items**: Tap edit icon ✏️
- ✅ **Delete Items**: Tap delete icon 🗑️
- ✅ **Logout**: Tap logout icon 🔒
- ✅ **Offline Storage**: No internet needed!

## 🔧 **Troubleshooting**

### **Common Issues & Solutions:**

#### **1. "No supported devices connected"**
```powershell
# Solution: Start Android emulator first
flutter devices
# Should show: Android SDK built for x86_64 (mobile) • emulator-5554
```

#### **2. "Package dependencies error"**
```powershell
# Solution: Clean and reinstall
flutter clean
flutter pub get
```

#### **3. "Build failed"**
```powershell
# Solution: Check Flutter setup
flutter doctor
# Fix any issues shown
```

#### **4. "App crashes on startup"**
```powershell
# Solution: Check logs
flutter run --verbose
# Look for specific error messages
```

## 📁 **Project Structure**

```
lib/
├── main.dart                 # App entry point (no Firebase!)
├── models/
│   └── grocery_item.dart     # Data model for SQLite
├── services/
│   ├── auth_service.dart     # Local authentication
│   └── database_service.dart # SQLite database operations
└── screens/
    ├── login_screen.dart     # Local login
    ├── register_screen.dart  # Local registration
    └── home_screen.dart      # Grocery list management
```

## 🔒 **How Authentication Works**

### **Local Authentication System:**
- **User accounts** stored in SharedPreferences
- **Passwords** are hashed using SHA-256
- **Session management** with persistent login
- **No server required** - everything local!

### **Data Storage:**
- **Grocery items** stored in SQLite database
- **User-specific data** - each user sees only their items
- **Offline first** - works without internet
- **Data persists** between app sessions

## 📊 **Database Schema**

### **Users (SharedPreferences):**
```json
{
  "users": {
    "user@example.com": {
      "id": "1698234567890",
      "email": "user@example.com", 
      "password": "hashed_password",
      "createdAt": "2024-10-27T10:30:00.000Z"
    }
  }
}
```

### **Grocery Items (SQLite):**
```sql
CREATE TABLE grocery_items (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  isBought INTEGER NOT NULL DEFAULT 0,
  uid TEXT NOT NULL,
  createdAt TEXT NOT NULL
);
```

## 🎨 **Features Included**

### ✅ **Authentication:**
- Email/password registration
- Secure login system
- Password hashing
- Session persistence
- Logout functionality

### ✅ **Grocery Management:**
- Add new items
- Mark items as bought/unbought
- Edit item names
- Delete items
- Real-time UI updates
- User-specific data isolation

### ✅ **UI/UX:**
- Material Design 3
- Green accent theme
- Loading states
- Error handling
- Success messages
- Clean, modern interface

## 🚀 **Running Commands**

### **Development:**
```powershell
# Run in debug mode
flutter run

# Run with hot reload
flutter run --hot

# Run on specific device
flutter run -d emulator-5554
```

### **Building:**
```powershell
# Build APK for testing
flutter build apk

# Build release APK
flutter build apk --release
```

### **Maintenance:**
```powershell
# Clean project
flutter clean

# Update dependencies
flutter pub upgrade

# Check for issues
flutter doctor
```

## 📱 **Testing the App**

### **Test Scenario 1: New User**
1. Launch app → Login screen appears
2. Tap "Sign Up"
3. Enter: `test@example.com` / `password123`
4. Should create account and go to home screen
5. Add grocery item: "Milk"
6. Mark as bought ✅
7. Logout and login again → Data should persist

### **Test Scenario 2: Multiple Users**
1. Create user: `user1@test.com`
2. Add items: "Bread", "Eggs"
3. Logout
4. Create user: `user2@test.com`  
5. Add items: "Rice", "Chicken"
6. Each user should see only their own items

## 🔄 **Data Persistence**

### **What Gets Saved:**
- ✅ User accounts (email/password)
- ✅ Login sessions
- ✅ Grocery items per user
- ✅ Item bought status
- ✅ Creation timestamps

### **What Doesn't Get Saved:**
- ❌ Temporary UI state
- ❌ Form input (cleared after submit)
- ❌ Error messages

## 🎉 **Success Indicators**

### **App is working correctly when:**
1. **Login/Register** works without errors
2. **Grocery items** can be added/edited/deleted
3. **Data persists** after app restart
4. **Multiple users** have separate data
5. **No internet required** - works offline
6. **UI is responsive** with proper feedback

## 💡 **Pro Tips**

### **Development:**
- Use **hot reload** (`r` in terminal) for quick UI changes
- Use **hot restart** (`R` in terminal) for logic changes
- Check **Flutter Inspector** in IDE for UI debugging

### **Testing:**
- Test with **multiple user accounts**
- Test **app restart** to verify data persistence
- Test **offline functionality** (airplane mode)

## 🆘 **Need Help?**

### **If app won't start:**
1. Check `flutter doctor` output
2. Ensure emulator is running
3. Try `flutter clean && flutter pub get`
4. Check Android SDK is properly installed

### **If data isn't saving:**
1. Check device storage permissions
2. Look for error messages in console
3. Try creating new user account
4. Restart app and check persistence

---

## 🎯 **Ready to Go!**

Your grocery list app is now **Firebase-free** and ready to use! 

**Key Benefits:**
- 🚀 **Faster startup** (no Firebase initialization)
- 📱 **Offline-first** (works without internet)
- 🔒 **Privacy-focused** (data stays on device)
- 💰 **No costs** (no Firebase billing)
- 🛠️ **Simpler setup** (no external configuration)

**Just run:** `flutter pub get && flutter run` and start managing your grocery list! 🛒✨
