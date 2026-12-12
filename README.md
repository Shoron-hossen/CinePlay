<div align="center">
  <h1>🎬 CinePlay</h1>
  <h3>A Modern YouTube and YouTube Music Client for Android</h3>
  
  <p>
    <img alt="Android 8.0+" src="https://img.shields.io/badge/Android-8.0%2B-green?style=for-the-badge&logo=android" />
    <img alt="License: GPL-3.0" src="https://img.shields.io/badge/License-GPL--3.0-blue?style=for-the-badge" />
    <img alt="Kotlin" src="https://img.shields.io/badge/Kotlin-purple?style=for-the-badge&logo=kotlin" />
  </p>

  <p>
    CinePlay is a privacy-respecting YouTube and YouTube Music client for Android built with Jetpack Compose and Material 3.<br>
    It includes an on-device recommendation engine that learns what you like — no accounts, no tracking, no data leaves your phone.
  </p>
</div>

---

## ✨ Why CinePlay?

Most open-source YouTube clients give you playback but no way to discover new content. You either use the official app and get tracked, or you use an alternative and lose recommendations entirely.

**CinePlay gives you both.** The recommendation engine learns what you like by analyzing your watch behavior locally. It never leaves your device. You can inspect everything it knows about you, adjust it, or wipe it at any time.

---

## 🎯 Features

### 📹 Video Playback
- **High-Quality Streaming** - Up to 1080p with ExoPlayer (Media3)
- **SponsorBlock Integration** - Auto-skip sponsors, intros, outros, and filler segments
- **DeArrow Support** - Community-sourced thumbnails and titles replace clickbait
- **Return YouTube Dislike** - See real dislike counts
- **Background Playback** - Audio continues with screen off
- **Picture-in-Picture** - Watch while using other apps
- **Casting Support** - Stream to TVs and devices
- **Playback Speed Control** - 0.25x to 2x speed adjustment
- **Video Chapters** - Quick navigation through chapter markers
- **Gesture Controls** - Swipe for brightness, volume, and seeking
- **Subtitle Support** - Customizable fonts, colors, and backgrounds
- **Download Support** - VP9, AV1, and standard formats
- **Resume Playback** - Pick up where you left off

### 🎵 Music Experience
- **Dedicated Music Player** - Beautiful album art and visualizations
- **Queue Management** - Add, remove, reorder tracks easily
- **Shuffle & Repeat** - Full control over playback modes
- **Persistent Mini Player** - Control music across the app
- **Synchronized Lyrics** - See lyrics as they're being sung
- **YouTube Music Integration** - Access full music catalog
- **Variable Speed** - Adjust playback speed for music too

### 🤖 Smart Recommendations
- **100% On-Device Processing** - No server, no telemetry, no account needed
- **Adaptive Learning** - Learns from watch history, searches, likes, and skips
- **Context Awareness** - Distinguishes weekday/weekend and time-of-day patterns
- **Content Diversity** - Prevents feed collapse into repetitive topics
- **Smart Discovery** - Introduces new content when detecting boredom
- **Quality Filtering** - Uses engagement signals to filter low-quality videos
- **Full Transparency** - Dashboard shows what the algorithm knows and why
- **Portable Profile** - Export and import your recommendation profile

### 📚 Library Management
- **Watch History** - Local history with search and filters
- **Playlists** - Create and manage custom playlists
- **Favorites** - Quick access to liked content
- **Shorts Feed** - Dedicated feed with bookmarking
- **Continue Watching** - Resume videos where you left off
- **Subscription Management** - Organize and track your subscriptions
- **Offline Downloads** - Save content for offline viewing

### 🔒 Privacy First
- **No Google Account Required** - Use without signing in
- **No Ads or Tracking** - Zero analytics or data collection
- **Local Data Storage** - Everything stays on your device
- **Import/Export** - Full control over your data
- **NewPipe Compatibility** - Import subscriptions and history

### 🎨 Beautiful Design
- **11 Themes** - Light, Dark, OLED Black, Ocean Blue, Forest Green, Sunset Orange, Purple Nebula, Midnight Black, Rose Gold, Arctic Ice, Crimson Red
- **Jetpack Compose** - Modern, fluid Android UI
- **Material 3** - Latest Material Design guidelines
- **Customizable Appearance** - Personalize your experience

---

## 📱 Screenshots

<div align="center">
  <table>
    <tr>
      <td align="center"><b>Home Feed</b><br><img src="Assets/Home.jpeg" width="240"></td>
      <td align="center"><b>Video Player</b><br><img src="Assets/VideoPlayer.jpeg" width="240"></td>
      <td align="center"><b>Shorts</b><br><img src="Assets/Shorts.jpeg" width="240"></td>
    </tr>
  </table>
  <details>
    <summary><b>More screenshots</b></summary>
    <table>
      <tr>
        <td align="center"><b>Subscriptions</b><br><img src="Assets/Subscriptions.jpeg" width="240"></td>
        <td align="center"><b>Channel View</b><br><img src="Assets/Channel.jpeg" width="240"></td>
        <td align="center"><b>Playlist</b><br><img src="Assets/Playlist.jpeg" width="240"></td>
      </tr>
      <tr>
        <td align="center"><b>Music Hub</b><br><img src="Assets/Music.jpeg" width="240"></td>
        <td align="center"><b>Music Player</b><br><img src="Assets/MusicPlayer.jpeg" width="240"></td>
        <td align="center"><b>Lyrics</b><br><img src="Assets/Lyrics.jpeg" width="240"></td>
      </tr>
      <tr>
        <td align="center"><b>Artist Page</b><br><img src="Assets/Artist.jpeg" width="240"></td>
        <td align="center"><b>Album</b><br><img src="Assets/Album.jpeg" width="240"></td>
        <td align="center"><b>Your Library</b><br><img src="Assets/Library.jpeg" width="240"></td>
      </tr>
      <tr>
        <td align="center"><b>Your Taste</b><br><img src="Assets/YourTaste.jpeg" width="240"></td>
        <td align="center"></td>
        <td align="center"></td>
      </tr>
    </table>
  </details>
</div>

---

## 📥 Download

### APK Installation

Download the latest APK from the [Releases](https://github.com/Shoron-hossen/CinePlay/releases) page.

**Requirements:** Android 8.0 (Oreo) or higher

#### Which APK?

| Your Device | APK to Download |
|-------------|----------------|
| Most phones and tablets (64-bit) | `cineplay-arm64-v8a.apk` |
| Older 32-bit phones | `cineplay-armeabi-v7a.apk` |
| Any device (universal, larger) | `cineplay.apk` |

**Not sure?** `cineplay-arm64-v8a.apk` works on almost every modern phone. `cineplay.apk` works on all devices.

---

## 🛠️ Build from Source

### Prerequisites
- **Android Studio** - Hedgehog (2023.1.1) or newer
- **JDK 17** - Required for Kotlin and Android development
- **Git** - For cloning the repository

### Steps

```bash
# Clone the repository
git clone https://github.com/Shoron-hossen/CinePlay.git
cd CinePlay

# Build debug APK
./gradlew assembleGithubDebug

# Build release APK (requires signing key)
./gradlew assembleGithubRelease

# Install debug build to connected device
./gradlew installGithubDebug
```

**Product Flavors:**
- `github` - Default flavor with in-app updater
- `foss` - FOSS-only build without proprietary components

Always use flavor-prefixed tasks: `assembleGithubDebug`, `assembleFossRelease`, etc.

---

## 🤝 Contributing

Contributions are welcome! Whether it's bug fixes, new features, documentation, or translations, your help makes CinePlay better.

### How to Contribute

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### Development Guidelines

- Write clean, readable Kotlin code
- Follow Material Design 3 principles
- Test on multiple Android versions
- Document new features and APIs
- Keep performance in mind (this is a media player!)

For detailed guidelines, see [CONTRIBUTING.md](CONTRIBUTING.md)

---

## 🌍 Translations

Help translate CinePlay into your language! We welcome contributions from translators worldwide.

**How to contribute translations:**
1. Check existing translations in `app/src/main/res/values-*/strings.xml`
2. Add or update translations for your language
3. Submit a pull request

---

## 📄 License

**CinePlay** is Free and Open Source Software licensed under the **GNU General Public License v3.0 (GPLv3)**.

```
Copyright © 2025-2026 Shoron Hossen

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
GNU General Public License for more details.
```

**For Developers:** Any project using CinePlay's source code must also be open source under GPLv3. You may not use this code in proprietary or closed-source applications.

See [LICENSE](LICENSE) for the full text.

---

## 🙏 Acknowledgments

CinePlay builds upon the excellent work of many open source projects:

- **[NewPipeExtractor](https://github.com/TeamNewPipe/NewPipeExtractor)** - YouTube data extraction
- **[NewPipe](https://github.com/TeamNewPipe/NewPipe)** - Inspiration and architectural guidance
- **[PipePipe](https://codeberg.org/NullPointerException/PipePipe)** - SABR and InnerTube implementation
- **[LibreTube](https://github.com/LibreTube/LibreTube)** - SponsorBlock and DeArrow integration
- **[ExoPlayer/Media3](https://github.com/google/ExoPlayer)** - Android media playback
- **[Jetpack Compose](https://developer.android.com/jetpack/compose)** - Modern Android UI
- **[Material Design 3](https://m3.material.io/)** - Design system

---

## 📞 Contact & Support

- **Issues:** [GitHub Issues](https://github.com/Shoron-hossen/CinePlay/issues)
- **Discussions:** [GitHub Discussions](https://github.com/Shoron-hossen/CinePlay/discussions)
- **Email:** shoronhossen@example.com

---

## ⭐ Star History

If you find CinePlay useful, please consider giving it a star on GitHub! It helps the project grow and reach more users.

---

<div align="center">
  <sub>Built with ❤️ for the open source community</sub>
  <br>
  <sub>Made by Shoron Hossen</sub>
</div>
