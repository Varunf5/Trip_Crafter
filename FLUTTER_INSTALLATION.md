# Flutter Installation Guide for Windows

Your Flutter SDK is not installed yet. Follow these steps to install it and run TripCrafter.

## Step 1: Download Flutter SDK

1. Visit: https://flutter.dev/docs/get-started/install/windows
2. Click **"Download Flutter SDK"** (latest stable version)
3. Extract the downloaded ZIP file to a convenient location (e.g., `C:\src\flutter`)

**Example:**
- Download to: `C:\Users\varun\Downloads\flutter_windows_3.x.x-stable.zip`
- Extract to: `C:\src\flutter`

## Step 2: Add Flutter to PATH

### Option A: Using PowerShell (Recommended)

Run PowerShell as Administrator and execute:

```powershell
# Set Flutter path
$FlutterPath = "C:\src\flutter\bin"

# Add to PATH permanently
[Environment]::SetEnvironmentVariable(
    "PATH",
    $env:PATH + ";$FlutterPath",
    [EnvironmentVariableTarget]::User
)

# Verify installation
refreshenv
flutter --version
```

### Option B: Manual PATH Configuration

1. Press `Win + X` and select "System"
2. Click "Advanced system settings"
3. Click "Environment Variables"
4. Under "User variables", click "New"
5. Variable name: `PATH`
6. Variable value: `C:\src\flutter\bin`
7. Click OK and restart PowerShell

## Step 3: Verify Installation

Open a new PowerShell terminal and run:

```powershell
flutter --version
```

You should see output like:
```
Flutter 3.x.x • channel stable
```

## Step 4: Set Up Flutter for Your System

Run:

```powershell
flutter doctor
```

This checks your system for required dependencies. Follow any recommendations.

### For Android Development (Optional)
- Install Android Studio or Android SDK
- Connect an Android device or set up Android emulator

### For iOS Development (Optional)
- Requires macOS with Xcode installed
- Not available on Windows

### For Web Development (Optional)
- Already included with Flutter
- Just enable it: `flutter config --enable-web`

## Step 5: Run TripCrafter

Once Flutter is installed:

```powershell
cd C:\Users\varun\OneDrive\Desktop\trip_adviser

flutter pub get

flutter run
```

## Troubleshooting

### Issue: "flutter command not found"
**Solution:** 
1. Verify extraction path is correct
2. Check PATH includes `C:\src\flutter\bin` (or your extraction path)
3. Restart PowerShell to apply PATH changes

### Issue: "Unable to locate Android SDK"
**Solution:**
1. Install Android Studio from https://developer.android.com/studio
2. Run `flutter doctor` again
3. Follow any prompts to install missing components

### Issue: "No devices found"
**Solution:**
1. Enable USB debugging on Android phone, OR
2. Start Android Emulator from Android Studio, OR
3. Run with `-d windows` for Windows desktop

## Quick Start After Installation

```powershell
cd C:\Users\varun\OneDrive\Desktop\trip_adviser
flutter pub get
flutter run
```

The app will compile and launch. Select a device when prompted.

## Need Help?

- Flutter Docs: https://flutter.dev/docs
- Flutter Community: https://flutter.dev/community
- Stack Overflow: Tag with `flutter`

---

**After installing Flutter, come back and run:**
```powershell
flutter run
```

The TripCrafter app will launch and you'll see the splash screen! 🚀
