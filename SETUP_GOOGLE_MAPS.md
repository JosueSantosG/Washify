# Setup Google Maps

To run the application with Google Maps, you must configure the API Key manually in the Android and iOS platform files.

## 1. Get an API Key
Go to the [Google Cloud Console](https://console.cloud.google.com/), create a project, enable "Maps SDK for Android" and "Maps SDK for iOS", and generate an API Key.

## 2. Android Configuration
Open `android/app/src/main/AndroidManifest.xml` and add the following metadata inside the `<application>` tag:

```xml
<manifest ...>
    <application ...>
        <!-- Add this tag -->
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="YOUR_API_KEY_HERE"/>
    </application>
</manifest>
```

## 3. iOS Configuration
Open `ios/Runner/AppDelegate.swift` and import GoogleMaps, then provide the key in `application(_:didFinishLaunchingWithOptions:)`:

```swift
import UIKit
import Flutter
import GoogleMaps  // Add this

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GMSServices.provideAPIKey("YOUR_API_KEY_HERE") // Add this
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

Or, if you prefer `Info.plist` (only for some configurations or if using a specific loader), check the official plugin documentation. But `AppDelegate.swift` is the recommended way for the plugin.

## 4. Run the App
```bash
flutter run
```
