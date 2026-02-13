# Configuration Example for Facturo AI

## Android Keystore Configuration

Create a file `android/key.properties` with:

```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=YOUR_KEY_ALIAS
storeFile=/path/to/your/keystore.jks
```

## Generate Android Keystore

```bash
keytool -genkey -v -keystore android/release-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias facturo_ai_key
```

## Firebase Configuration

1. Create a Firebase project at https://console.firebase.google.com
2. Download `google-services.json` for Android
3. Place in `android/app/google-services.json`
4. Download `GoogleService-Info.plist` for iOS
5. Place in `ios/Runner/GoogleService-Info.plist`

## Environment Variables

Create a `.env` file at the root:

```env
# Firebase
FIREBASE_API_KEY=your_api_key
FIREBASE_PROJECT_ID=your_project_id

# Google Cloud Vision (OCR)
GOOGLE_CLOUD_API_KEY=your_api_key

# External APIs
PENNYLANE_API_KEY=your_api_key
SAGE_API_KEY=your_api_key
QUICKBOOKS_API_KEY=your_api_key
```

## Security Notes

⚠️ **NEVER commit these files to version control:**
- `android/release-key.jks`
- `android/key.properties`
- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`
- `.env`

These files contain sensitive credentials and should be stored securely outside of version control.
