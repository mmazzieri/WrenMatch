# The phone apps

`mobile/android` (Kotlin, Jetpack Compose, Media3) and `mobile/ios` (SwiftUI, AVFoundation) are thin
apps on the library of [MusicCraft](https://github.com/mmazzieri/musiccraft), taken at one commit of its `main`: the same Rust code as the desktop reads and merges the shared folder's
catalogue, so a phone is one more computer in [the library folder](https://github.com/mmazzieri/musiccraft/blob/main/docs/library-format.md). It writes only its
own three files, with a random device id it makes once.

What they do in this first version: choose the MusicCraft folder, show albums, songs (with a search) and
playlists, play the songs whose file is on the phone in the background, with the system's media controls,
count plays and skips, and set love and ratings. Songs whose file is not on the phone are shown greyed.
Not yet: music servers, radio, Spotify, editing playlists, artwork.

## Where the folder is

- **Android**: the folder is chosen with the system's folder picker and reached through its document
  access, so it can be on the phone, on a memory card, or in a sync app that offers its folders to other
  apps (Syncthing, for one). A file is written by replacing its content: the document access has no atomic
  rename, so the app keeps its own copy of its files and a damaged file is set aside, not written over.
- **iOS**: the folder is chosen in Files; iCloud Drive and the sync apps that offer their folders in Files
  work. Reading and writing go through file coordination, and files are written atomically. Songs that
  iCloud has not downloaded are shown as not on the device.

## In the car

On Android the player is a media library service, so a car's screen (Android Auto) shows WrenMatch
with four tabs: playlists, albums, artists and songs. Only the songs whose file is on the phone are
listed, and lists without any are left out. Choosing a song plays its list from that song; a search,
typed or spoken, plays the songs it found. The rows come from the library (`car_children`,
`car_search`, `car_queue`; `crates/ffi/src/car.rs`), so the car sees what the phone's screens see.
No artwork yet. An app installed outside the Play Store appears in the car only once Android Auto's
developer settings allow unknown sources. CarPlay is not there yet.

## The bridge

`crates/ffi` builds `libwrenmatch_ffi`: a shared library for Android (`Core.call` through JNI) and a
static library for iOS (`wrenmatch_call` and `wrenmatch_free`, `mobile/ios/WrenMatch/WrenMatchCore.h`).
Both take one request in JSON and answer `{"ok": …}` or `{"error": "…"}`. The phone does the file work and
passes text in:

| `op` | Fields | Answers |
| --- | --- | --- |
| `open` | `device`, `device_name` | |
| `load` | `files`: every `Library/*.json` as `{name, text}`; `backups`: the app's own copy | `{songs, warnings, set_aside}`: rename each file in `set_aside` before writing it again |
| `found` | `files`: `{path, size}` below `Music/` | how many songs were added |
| `songs` | `search`, `sort`, `descending` | songs, each with `here` |
| `albums`, `playlists` | | lists |
| `song`, `playlist_songs` | `id` | |
| `set_loved`, `set_rating`, `played`, `skipped` | `id`, `loved` / `stars` | |
| `create_playlist`, `add_to_playlist`, `rename_playlist`, `delete_playlist` | | |
| `unsaved` | | `{name, text}` to write in `Library/` and in the app's own copy |
| `saved` | `names` | |
| `state` | | `{dirty, revision, songs}` |
| `car_children` | `parent`, `page`, `page_size` | `{nodes, total}`: a page of a car's list |
| `car_search` | `text` | rows of the songs found |
| `car_queue` | `id` (a song row) or `list` (a whole list) | `{songs, start}`: what it plays |

Only `crates/ffi/src/android.rs` and `crates/ffi/src/c.rs` use `unsafe`: naming the functions for C and Java,
and taking and giving back C strings.

## Building

Android, on a computer with the Android SDK and NDK (Android Studio installs both):

```sh
rustup target add aarch64-linux-android x86_64-linux-android
cargo install cargo-ndk
cd mobile/android && ./gradlew assembleDebug    # or open the folder in Android Studio
```

iOS, on a Mac with Xcode:

```sh
rustup target add aarch64-apple-ios aarch64-apple-ios-sim x86_64-apple-ios
brew install xcodegen
cd mobile/ios && ./generate.sh && open WrenMatch.xcodeproj
```

To try the Android app, it goes through Google Play's internal testing track: the `Play internal
testing` workflow builds the bundle signed with the upload key and sends it there, by hand on any
branch (Actions › Play internal testing › Run workflow), and the
testers get it as an update from Play. The secrets it needs are listed at the top of
`.github/workflows/play.yml`; the first bundle of a new app is uploaded by hand in Play Console,
from the workflow's artifact.

Xcode builds the Rust library itself (`mobile/ios/build-rust.sh`). To run on an iPhone, choose a team in
Signing & Capabilities. The `Mobile` workflow builds both apps on every change to them, and keeps the
Android build as an artifact.

## Another brand

The licence lets anyone publish the phone apps under a name of their own. The same code builds under another brand from a file kept outside the repository; nothing in it needs editing, and a build without such a file is WrenMatch's. One file serves both phones, a properties file in UTF-8:

```properties
appName=Example Player
applicationId=org.example.player
bundleId=org.example.player-ios
serviceUrl=https://sync.example.org
icons=res
```

| Key | What it is |
|---|---|
| `appName` | The name under the icon and at the top of the app; one line of at most 50 characters. |
| `applicationId` | The app's identifier on Android and in its store, like `org.example.player`. |
| `bundleId` | The app's identifier on iOS. Optional: without it, `applicationId`, which then must not contain `_`. |
| `serviceUrl` | The address of the synchronisation service the app uses by default, `https://` only; empty for none. The builds put it in `BuildConfig.SERVICE_URL` (Android) and in `ServiceURL` of `Info.plist` (iOS). The app has no such service yet: the field is reserved for it, nothing reads it today, and setting it does not make the app synchronise. |
| `icons` | A folder, relative to the file. Android takes `mipmap-mdpi`, `mipmap-hdpi`, `mipmap-xhdpi`, `mipmap-xxhdpi` and `mipmap-xxxhdpi`, each holding an `ic_launcher.png` (48, 72, 96, 144 and 192 pixels); iOS takes `ios-1024.png` (1024 pixels, square, with no transparency). Nothing else is taken from it. |

`appName`, `icons` and `applicationId` (on iOS, `bundleId` can stand for it) are required, and an unknown key stops the build, so a misspelt one is not silently ignored. The file is chosen on the command line, or by its path in `WRENMATCH_BRAND`:

- **Android**: `./gradlew assembleRelease -Pbrand=/path/to/brand.properties`; a relative path starts from `mobile/android`.
- **iOS**: `./generate.sh /path/to/brand.properties`, which makes the Xcode project under that brand; a relative path starts from `mobile/ios`.

WrenMatch's own brand is `mobile/brand/wrenmatch`, and `mobile/brand/example` is the example above, which the `Mobile` workflow builds on both to check that every value reaches the app.

The texts that name MusicCraft stay as they are: they speak of the program on the computer and of its folder, which keep that name whatever the phone app is called. The version, the signing key and the store listing are the publisher's own and are not part of the brand file.
