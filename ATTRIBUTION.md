# Attribution

## Provenance

WrenMatch is the phone app of MusicCraft (https://github.com/mmazzieri/musiccraft). Its files were moved here from MusicCraft with their history; MusicCraft's library, which reads and writes the shared catalogue, is a dependency, and its own third-party material is listed in MusicCraft's `ATTRIBUTION.md`.

| File | Source | License |
|---|---|---|
| `assets/wrenmatch-source.jpeg` (an engraved wren singing on a tuning fork, on a dark teal tile) | Made for WrenMatch by Mauro Mazzieri with Google Gemini (image generation, December 2026) | MIT OR Apache-2.0 |
| `mobile/brand/wrenmatch/res/` (the app's icons) | Trimmed and scaled from it by `tools/icons.py` | MIT OR Apache-2.0 |
| `mobile/brand/example/res/` (a white ring on a blue tile: the example brand's icon) | Drawn by a script for CranePurse (https://github.com/mmazzieri/CranePurse), by the same author | MIT OR Apache-2.0 |
| `mobile/brand/`, `mobile/ios/generate.sh` and the brand reader in `mobile/android/app/build.gradle.kts` | From CranePurse, by the same author | MIT OR Apache-2.0 |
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
