# StreamBeats

A Spotify-like music streaming UI built with **Qt 6 / QML** on top of a **mock C++ backend**.
The QML layer is strictly presentational — it lays out screens and binds to backend
properties/models/signals. All state and business logic lives in C++, behind the interface
described below, so the mock backend can later be replaced with a real one **without touching
any QML**.

## Build & run

Requirements: Qt 6.4+ (Quick, QuickControls2), CMake 3.16+, a C++17 compiler.

```bash
cmake -B build
cmake --build build -j$(nproc)
./build/appStreamBeats
```

Resize the window below 720px wide to see the compact/mobile layout (bottom nav + mini
player + full-screen Now Playing) instead of the desktop sidebar + docked player bar.

## Project layout

```
src/types/        Track, Playlist, Artist, Album value structs
src/models/        QAbstractListModel subclasses (TrackModel, PlaylistModel, AlbumModel,
                    ArtistModel, GenreModel) — expose named roles to QML
src/settings/       Settings singleton — all themeable/user preferences
src/controllers/    HomeController, SearchController, LibraryController,
                    PlaylistController, ArtistController, PlayerController
src/mockdata/       Hardcoded mock catalog (playlists, tracks, artists, genres)
qml/Theme.qml       Singleton deriving every visual token from Settings, live
qml/components/     Reusable presentational components
qml/screens/        Home / Search / Library / Playlist / Artist / Settings
qml/player/         PlayerBar (desktop), MiniPlayer + NowPlayingScreen (mobile)
qml/Main.qml         Adaptive shell: switches sidebar+PlayerBar vs BottomNav+MiniPlayer
                    at the 720px breakpoint
```

## The backend contract

Everything QML touches is declared `QML_ELEMENT` / `QML_SINGLETON` and registered through
the `StreamBeats` QML module (see `qt_add_qml_module` in `CMakeLists.txt`). A real backend
only needs to reimplement these C++ classes with the same properties, invokables, signals,
and model roles — no QML file needs to change.

### Settings (singleton)
Appearance: `themePreset`, `accentColor`, `fontFamily`, `uiScale` (0.8–1.5).
Playback: `defaultVolume`, `crossfadeEnabled`, `crossfadeSeconds`, `normalizeVolume`,
`audioQuality` (enum `Low|Normal|High|Lossless`).
General: `language`, `launchAtStartup`, `closeToTray`.
`resetToDefaults()`, `availableFonts()`, `availableThemes()`, `availableLanguages()`.
Every setter emits its `NOTIFY` signal — `Theme.qml` rebinds live from these.

### Theme (QML singleton, `qml/Theme.qml`)
Derives every color/font/spacing token from `Settings`. Exposes `Theme.dp(px)` /
`Theme.sp(px)` scaling helpers. No component should ever write a literal color, font, or
size — everything routes through `Theme`.

### Models (QAbstractListModel, named roles)
- `TrackModel` — id, title, artist, album, durationText, coverUrl, isPlaying
- `PlaylistModel` — id, title, description, coverUrl
- `AlbumModel` — id, title, artistName, year, coverUrl
- `ArtistModel` — id, name, followers, imageUrl
- `GenreModel` — name, color, thumbnailUrl

### Controllers
- **HomeController** — `greeting`; `madeForYou`/`newReleases`/`quickTiles` models;
  `showAllMadeForYou()`, `showAllNewReleases()`, `openLibraryRequested` signal.
- **SearchController** — `genres` model; `searchText`; `search(text)`; result models.
- **LibraryController** — `playlists`/`albums`/`artists` models; `openPlaylist(id)`,
  `openArtist(id)`; emits `openPlaylistRequested`/`openArtistRequested` (consumed by
  `Main.qml` to drive navigation + tell `PlaylistController`/`ArtistController` to load).
- **PlaylistController** — `title`, `description`, `ownerName`, `trackCountText`,
  `durationText`, `coverUrl`, `isLiked`, `tracks` model; `load(id)`, `play()`,
  `playTrack(index)`, `toggleLike()`.
- **ArtistController** — `name`, `followersText`, `imageUrl`, `isFollowed`, `popular`/
  `albums` models; `load(id)`, `play()`, `toggleFollow()`.
- **PlayerController** (global singleton) — `hasTrack`, `title`, `artist`, `coverUrl`,
  `isPlaying`, `positionMs`, `durationMs`, `positionText`, `durationText`, `progress`,
  `shuffle`, `repeatMode` (enum `Off|All|One`), `volume`, `isLiked`;
  `play()`, `pause()`, `toggle()`, `next()`, `previous()`, `seek(fraction)`,
  `setVolume(v)`, `toggleShuffle()`, `cycleRepeat()`, `toggleLike()`,
  `playTrackFromPlaylist(playlistId, index)`. A `QTimer` (250ms tick) simulates playback
  position and auto-advances at track end honoring `repeatMode`/`shuffle`. Starts with no
  track loaded (`hasTrack: false`).

## Plugging in a real backend

Replace the implementations under `src/` (models query a real catalog/API instead of
`MockData`; `PlayerController` drives a real audio engine instead of the position timer)
while keeping the class names, `Q_PROPERTY`/`Q_INVOKABLE`/signal signatures, and model
roles identical. Nothing under `qml/` needs to change.
