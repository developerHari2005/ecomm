# Android APK Build Guide

## Prerequisites

To build Android APK files for this Flutter application, you need to install the Android NDK (Native Development Kit).

## NDK Installation Steps

### Option 1: Using Android Studio (Recommended)

1. Open **Android Studio**
2. Click on **Tools** → **SDK Manager**
3. In the SDK Manager window, go to the **SDK Tools** tab
4. Check the box for **NDK (Side by side)**
5. The required version is: **27.0.12077973** (as specified in `android/app/build.gradle`)
6. Click **Apply** and then **OK** to install
7. Wait for the installation to complete

### Option 2: Using Command Line (sdkmanager)

```bash
# Using Android SDK command-line tools
sdkmanager --install "ndk;27.0.12077973"
```

## Building the APK

After installing the NDK, you can build the APK using these commands:

### Debug APK
```bash
flutter build apk --debug
```

### Release APK (for distribution)
```bash
flutter build apk --release
```

### Build for specific architecture
```bash
# For ARM 64-bit (most modern devices)
flutter build apk --target-platform android-arm64

# For ARM 32-bit
flutter build apk --target-platform android-arm

# For all architectures (larger file size)
flutter build apk
```

## Build Output Location

The APK file will be created at:
```
build/app/outputs/flutter-apk/app-release.apk
```

Or for debug builds:
```
build/app/outputs/flutter-apk/app-debug.apk
```

## Troubleshooting

### Error: "NDK not configured"
- Make sure you've installed NDK version 27.0.12077973
- Restart Android Studio after installation
- Run `flutter clean` and try building again

### Error: "Failed to download any source lists"
- This is a network warning and can be ignored if the build succeeds
- It occurs when Gradle can't download remote repository manifests
- The build should still complete successfully

### Gradle Sync Failed
```bash
# Clean the project
flutter clean

# Get dependencies
flutter pub get

# Try building again
flutter build apk --debug
```

## Additional Information

- The app uses Firebase, so make sure you have the `google-services.json` file in `android/app/`
- The minimum Android SDK version is 21 (Android 5.0)
- The target SDK version is 34 (Android 14)

## New Features in This Build

### For Sellers:
- **Add Products**: Sellers can now add products with images from the Seller Dashboard
- **Manage Orders**: Sellers can view and update order status (Dispatched, Delivered)
- Products are automatically linked to the seller's account

### For Buyers:
- **Order Status Tracking**: View real-time order status updates
- **Status Badges**: Visual indicators for Pending, Dispatched, and Delivered orders
- Order status changes are reflected immediately in the buyer's order history

## Firebase Requirements

Make sure these Firebase services are enabled:
1. **Firebase Authentication** (Email/Password and Google Sign-In)
2. **Cloud Firestore** (for storing products, orders, and user data)
3. **Firebase Storage** (for storing product images)

All Firebase configurations are already set up in the project files.
