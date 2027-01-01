# PrimerPaso Mobile

Flutter app for PrimerPaso: sign-up, sign-in, profile, balance and transactions,
using the same API as the web app.

## Run it (for the jury)

You need [Flutter](https://docs.flutter.dev/get-started/install) (Dart 3.14 or
newer) and an Android emulator.

**1. Start the API** following the
[backend steps](https://github.com/PrimerPasoBank/primerpaso-backend#run-it-for-the-jury).

**2. Run the app** (with the emulator open)

```sh
git clone https://github.com/PrimerPasoBank/primerpaso-mobile.git
cd primerpaso-mobile
flutter pub get
flutter run
```

**3. Sign in** with `carlos@primerpaso.test` and the password in `README.txt` in the
[Drive folder](https://drive.google.com/drive/folders/10z6VcMzWkpR8wzvzT1bnrTJo89CmB-zS?usp=sharing).

The emulator reaches the API at `http://10.0.2.2:3100` on its own. Operator and
admin accounts only work on the web. The passkey money account is activated on
the web.

## Physical phone or release build

Pass the HTTPS address of the API:

```sh
flutter run --dart-define=BACKEND_URL=https://api.example.com
```

## Email codes

For sign-up and sign-in codes, the Supabase email templates must include
`{{ .Token }}`. If the API requires Turnstile, the mobile email forms still need
the challenge.

## Google sign-in (optional)

- Enable Google in the Supabase project the API uses, and put the **web** OAuth
  client ID in `GOOGLE_WEB_CLIENT_ID`.
- Android: register the application ID and signing SHA-1 in Google Cloud.
- iOS: pass `GOOGLE_IOS_CLIENT_ID` and register the reversed client ID scheme in
  Runner's URL Types.

```sh
flutter run --dart-define=GOOGLE_WEB_CLIENT_ID=WEB_ID.apps.googleusercontent.com
```
