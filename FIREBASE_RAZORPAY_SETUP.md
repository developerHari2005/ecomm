# Firebase and Razorpay Setup Guide

This guide will walk you through setting up Firebase and Razorpay for your e-commerce Flutter app.

## Firebase Setup

### Step 1: Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" or "Create a project"
3. Enter your project name (e.g., "MyEcommerceApp")
4. Accept the terms and click "Continue"
5. Choose whether to enable Google Analytics (recommended)
6. Click "Create project"

### Step 2: Add Flutter App to Firebase

1. In your Firebase project, click the Flutter icon (</>) or "Add app"
2. Select the platform(s) you're targeting (Web, Android, iOS)

### Step 3: Configure Web Platform

1. Click on the Web icon (</>)
2. Enter an app nickname (e.g., "Ecommerce Web App")
3. Check "Also set up Firebase Hosting" if you plan to host
4. Click "Register app"
5. You'll see a configuration object like this:

```javascript
const firebaseConfig = {
  apiKey: "AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
  authDomain: "your-app.firebaseapp.com",
  projectId: "your-app-id",
  storageBucket: "your-app.appspot.com",
  messagingSenderId: "123456789012",
  appId: "1:123456789012:web:abcdef1234567890"
};
```

6. **Copy these values** - you'll need them in Step 5

### Step 4: Enable Firebase Services

1. **Enable Authentication:**
   - In Firebase Console, go to "Build" → "Authentication"
   - Click "Get started"
   - Go to "Sign-in method" tab
   - Enable "Email/Password"
   - Click "Save"

2. **Set up Firestore Database:**
   - Go to "Build" → "Firestore Database"
   - Click "Create database"
   - Choose "Start in test mode" (for development)
   - Select a location close to your users
   - Click "Enable"

3. **Set up Storage (Optional):**
   - Go to "Build" → "Storage"
   - Click "Get started"
   - Choose "Start in test mode"
   - Click "Done"

### Step 5: Add Firebase Config to Your App

Open `ecommerce_app/lib/main.dart` and replace the placeholder values in the `FirebaseOptions` with your actual Firebase configuration:

```dart
await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: 'YOUR_API_KEY_HERE',                    // From firebaseConfig.apiKey
    appId: 'YOUR_APP_ID_HERE',                      // From firebaseConfig.appId
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',  // From firebaseConfig.messagingSenderId
    projectId: 'YOUR_PROJECT_ID',                   // From firebaseConfig.projectId
    storageBucket: 'YOUR_STORAGE_BUCKET',           // From firebaseConfig.storageBucket
  ),
);
```

### Step 6: Update Firestore Security Rules (Important!)

Before going to production, update your Firestore security rules:

1. Go to "Firestore Database" → "Rules"
2. Replace with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Products collection
    match /products/{productId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
    
    // Orders collection
    match /orders/{orderId} {
      allow read: if request.auth != null && 
                     (resource.data.userId == request.auth.uid || 
                      resource.data.sellerId == request.auth.uid);
      allow create: if request.auth != null;
    }
  }
}
```

3. Click "Publish"

---

## Razorpay Setup

### Step 1: Create Razorpay Account

1. Go to [Razorpay Dashboard](https://dashboard.razorpay.com/)
2. Click "Sign Up"
3. Fill in your business details
4. Verify your email and phone number

### Step 2: Get API Keys

1. Log in to [Razorpay Dashboard](https://dashboard.razorpay.com/)
2. Go to "Settings" → "API Keys"
3. Click "Generate Test Key" (for testing) or "Generate Live Key" (for production)
4. You'll see two keys:
   - **Key ID**: `rzp_test_XXXXXXXXXXXX` or `rzp_live_XXXXXXXXXXXX`
   - **Key Secret**: Click "Show" to reveal it

**⚠️ IMPORTANT:** 
- Never commit your Key Secret to version control
- Keep your live keys secure
- Use test keys during development

### Step 3: Add Razorpay Keys to Your App

You'll need to add these keys as environment variables or secrets in Replit:

1. Click on "Secrets" (🔒) in the left sidebar of Replit
2. Add the following secrets:
   - Key: `RAZORPAY_KEY_ID`
     Value: Your Razorpay Key ID (e.g., `rzp_test_XXXXXXXXXXXX`)
   - Key: `RAZORPAY_KEY_SECRET`
     Value: Your Razorpay Key Secret

3. Update `ecommerce_app/lib/services/payment_service.dart` to use these keys:

```dart
final keyId = const String.fromEnvironment('RAZORPAY_KEY_ID');
final keySecret = const String.fromEnvironment('RAZORPAY_KEY_SECRET');
```

### Step 4: Test Mode vs Live Mode

- **Test Mode**: Use test keys (`rzp_test_...`) for development
- **Live Mode**: Use live keys (`rzp_live_...`) for production
- Test payments won't charge real money
- Use [Razorpay Test Cards](https://razorpay.com/docs/payments/payments/test-card-details/) for testing

### Test Card Details (Test Mode Only):
- Card Number: `4111 1111 1111 1111`
- CVV: Any 3 digits
- Expiry: Any future date
- Name: Any name

---

## Verification Checklist

After setup, verify everything works:

### Firebase:
- [ ] Users can sign up with email/password
- [ ] Users can log in
- [ ] User data is stored in Firestore
- [ ] Firebase Authentication shows registered users

### Razorpay:
- [ ] Payment gateway opens on checkout
- [ ] Test payment succeeds
- [ ] Payment details appear in Razorpay Dashboard
- [ ] Order is created after successful payment

---

## Common Issues & Solutions

### Firebase Issues:

**"Firebase: Error (auth/configuration-not-found)"**
- Solution: Check that all Firebase config values are correct in `main.dart`

**"Missing or insufficient permissions"**
- Solution: Update Firestore security rules as mentioned in Step 6

### Razorpay Issues:

**"No key_id passed"**
- Solution: Ensure RAZORPAY_KEY_ID is set in Replit secrets

**"Payment failed"**
- Solution: In test mode, use test card details provided above

---

## Next Steps

1. ✅ Complete Firebase setup above
2. ✅ Complete Razorpay setup above
3. ✅ Test user registration and login
4. ✅ Test product browsing
5. ✅ Test checkout and payment flow
6. 🚀 Deploy your app!

---

## Support Resources

- [Firebase Documentation](https://firebase.google.com/docs)
- [Razorpay Documentation](https://razorpay.com/docs/)
- [Flutter Firebase Setup](https://firebase.flutter.dev/docs/overview)
- [Razorpay Flutter Plugin](https://pub.dev/packages/razorpay_flutter)

---

**Need Help?** 
- Firebase: Visit [Firebase Support](https://firebase.google.com/support)
- Razorpay: Contact [Razorpay Support](https://razorpay.com/support/)
