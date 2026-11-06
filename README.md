# BizzCard

A Flutter digital business card. It shows a circular profile picture, a contact QR code, the name, age, email and phone number.

## Run

```bash
flutter pub get
flutter run
```

Pick an Android or iOS device or emulator when asked, or run it in Chrome with `flutter run -d chrome`.

## Test

```bash
flutter test
```

## Change the details

Edit the constants at the top of `lib/main.dart`. The QR code in `assets/qr.png` holds the same contact, so replace it if the phone or email changes.

## Requirements covered

- AppBar titled "BizzCard" with a `blueAccent` background
- Circular profile picture using `CircleAvatar`
- Name in bold at font size 30
- Age, email and phone at font size 20
- Only standard Flutter packages

Bonus: QR code below the profile image, images stored as local assets, and icons in the AppBar and next to each field.