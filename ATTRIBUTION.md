# Attribution

## Provenance

WrenMatch is the phone app of MusicCraft (https://github.com/mmazzieri/musiccraft). Its files were moved here from MusicCraft with their history; MusicCraft's library, which reads and writes the shared catalogue, is a dependency, and its own third-party material is listed in MusicCraft's `ATTRIBUTION.md`.

| File | Source | License |
|---|---|---|
| The app's icons, `mobile/android/app/src/main/res/mipmap-*/` and `mobile/ios/MusicCraft/Assets.xcassets/AppIcon.appiconset/` (an engraved nightingale on a blue tile) | Made for MusicCraft by Mauro Mazzieri with Google Gemini (image generation, November 2026), scaled by MusicCraft's `tools/icons.py` | MIT OR Apache-2.0 |
| The Android player's buttons | Drawn in code, `mobile/android/…/Glyphs.kt` | MIT OR Apache-2.0 |

## Dependencies

| Component | Version | License |
|---|---|---|
| musiccraft-library (git, mmazzieri/musiccraft) | 1.1 | MIT OR Apache-2.0 |
| craft-atomic (git, storytold/craft-libs, through the library) | 0.1 | MIT OR Apache-2.0 |
| lofty (through the library) | 0.25 | MIT OR Apache-2.0 |
| option-ext (through the library's `dirs`), unmodified | 0.2 | MPL-2.0 |
| serde, serde_json | 1 | MIT OR Apache-2.0 |
| unicode-normalization | 0.1 | MIT OR Apache-2.0 |
| jni (Android only) | 0.21 | MIT OR Apache-2.0 |
| tempfile (tests only) | 3 | MIT OR Apache-2.0 |
| AndroidX: Core, Activity, Lifecycle, Compose with Material 3 and its core icons, Media3 (Gradle, not in this repository) | | Apache-2.0 |
| Android Gradle plugin, Kotlin and Compose Gradle plugins (build only, not in this repository) | | Apache-2.0 |
| `mobile/android/gradlew`, `gradlew.bat`, `gradle/wrapper/` (Gradle wrapper) | 8.14.3 | Apache-2.0 |
| SwiftUI, AVFoundation, MediaPlayer and the SF Symbols the iOS app names (part of iOS, not in this repository) | | Apple's SDK terms |
