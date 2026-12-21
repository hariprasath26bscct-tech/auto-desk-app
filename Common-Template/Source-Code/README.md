# First Aid Assist

An offline-first Flutter guide to common first-aid situations. It includes ten
searchable guides, step-by-step actions, safety warnings, saved favourites, and a
confirmed emergency dialer hand-off to India's emergency number, 112. Guide content
is bundled with the app; favourites are stored on-device with `shared_preferences`.

First-aid information is not a substitute for professional care. In a serious
emergency, call 112 and follow the emergency operator's instructions.

All Flutter commands run from this folder:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter run
flutter build web --release
flutter build apk --release
flutter build appbundle --release
# On macOS with Xcode:
flutter build ios --release
```

The Flutter SDK is available in the workspace at `..\..\flutter`; invoke
`..\..\flutter\bin\flutter.bat` directly if it is not on `PATH`. Android release
builds require the Android SDK and an accepted Android toolchain license. Web
release output is written to `build\web`. iOS builds require macOS and Xcode.

## Medical guidance

The bundled guidance is a concise first-response aid, not a diagnosis or
replacement for formal training. It is informed by the clinically reviewed
[St John Ambulance first-aid advice](https://www.sja.org.uk/first-aid-advice/)
and the [World Health Organization rabies guidance](https://www.who.int/news-room/fact-sheets/detail/rabies).
Call 112 for emergencies and follow the operator's instructions.
