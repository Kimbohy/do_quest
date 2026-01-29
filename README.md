# ⚔️ DoQuest - Pixel RPG Todo App

A gamified todo application with a retro 8-bit RPG theme that turns your daily tasks into epic quests!

## ✨ Features

### 🎮 Game-Inspired Interface

- **Retro Pixel Art Design**: Authentic 8-bit aesthetic with Press Start 2P font
- **RPG-Style Quest System**: Transform boring tasks into exciting quests
- **Character Progression**: Level up as you complete quests
- **Rewards System**: Earn EXP and GOLD for completing tasks

### 📋 Quest Management

- **Create Quests**: Add new quests with title, description, and difficulty
- **Difficulty Levels**:
  - 🟢 **Easy** - 10 EXP, 5 GOLD
  - 🟠 **Medium** - 25 EXP, 15 GOLD
  - 🔴 **Hard** - 50 EXP, 30 GOLD
  - 🟣 **Legendary** - 100 EXP, 75 GOLD
- **Quest Tracking**: View active and completed quests separately
- **Quest Details**: See full quest information with rewards

### 🎯 Player Progression

- **Experience System**: Gain EXP to level up
- **Level System**: 100 EXP per level (scales with level)
- **Gold Currency**: Accumulate gold as you complete quests
- **Statistics Tracking**: Monitor your completed quests and progress

### 🎉 Celebration Effects

- **Confetti Animation**: Colorful confetti burst when completing quests
- **Reward Display**: Beautiful reward screen showing earned EXP and GOLD
- **Smooth Animations**: Elastic animations for engaging feedback

### 💾 Data Persistence

- **Local Storage**: All quests and progress saved locally
- **SharedPreferences**: Fast and reliable data storage
- **Auto-save**: Your progress is always saved

## 🛠️ Technical Details

### Architecture

- **Clean Architecture**: Separation of concerns with models, repositories, providers, and UI
- **State Management**: Riverpod for reactive state management
- **Repository Pattern**: Abstracted data layer for flexibility

### Tech Stack

- **Flutter**: Cross-platform UI framework
- **Riverpod**: State management solution
- **SharedPreferences**: Local data persistence
- **Google Fonts**: Press Start 2P retro font
- **Confetti**: Celebration animations

### Project Structure

```
lib/
├── models/           # Data models (Quest, PlayerStats)
├── repositories/     # Data access layer
├── providers/        # State management providers
├── screens/          # UI screens
├── widgets/          # Reusable UI components
└── theme/            # App theming and styles
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.10.7 or higher)
- Dart SDK

### Development Setup

1. Clone the repository:

```bash
git clone <repository-url>
cd do_quest
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the app in development mode:

```bash
# For Linux
flutter run -d linux

# For Windows
flutter run -d windows

# For macOS
flutter run -d macos
```

### 📦 Building for Production (Linux)

#### Build the Release Binary

```bash
# Build for Linux (creates optimized release build)
flutter build linux --release
```

The built application will be in: `build/linux/x64/release/bundle/`

#### 🖥️ Installing on Debian/Ubuntu

After building, install the app on your Debian system:

```bash
# 1. Copy the bundle to your applications directory
sudo mkdir -p /opt/doquest
sudo cp -r build/linux/x64/release/bundle/* /opt/doquest/

# 2. Copy the application icon
sudo cp assets/icon.png /opt/doquest/icon.png

# 3. Create a desktop entry for the application menu
sudo nano /usr/share/applications/doquest.desktop
```

Add this content to the desktop file:

```ini
[Desktop Entry]
Name=DoQuest
Comment=Pixel RPG Todo App - Gamify your tasks
Exec=/opt/doquest/do_quest
Icon=/opt/doquest/icon.png
Terminal=false
Type=Application
Categories=Utility;Office;GTK;
StartupWMClass=do_quest
```

Save and exit (Ctrl+X, Y, Enter), then update the desktop database:

```bash
sudo update-desktop-database
```

#### 🔄 Upgrading to a New Version

When a new version is released:

```bash
# 1. Pull the latest changes
git pull origin main

# 2. Get updated dependencies
flutter pub get

# 3. Rebuild the release
flutter build linux --release

# 4. Replace the old installation
sudo rm -rf /opt/doquest/*
sudo cp -r build/linux/x64/release/bundle/* /opt/doquest/
sudo cp assets/icon.png /opt/doquest/icon.png

# 5. The desktop entry will still work - just restart the app
```

Or use this one-liner after pulling changes:

```bash && sudo cp assets/icon.png /opt/doquest/icon.png
flutter pub get && flutter build linux --release && sudo rm -rf /opt/doquest/* && sudo cp -r build/linux/x64/release/bundle/* /opt/doquest/
```

#### 🗑️ Uninstalling

To remove DoQuest from your system:

```bash
sudo rm -rf /opt/doquest
sudo rm /usr/share/applications/doquest.desktop
sudo update-desktop-database
```

Your quest data is stored separately in `~/.local/share/do_quest/` and won't be deleted during uninstallation.

## 🎨 Design Philosophy

DoQuest transforms the mundane task of managing todos into an exciting RPG adventure. The app features:

- **Pixel-Perfect Retro Design**: Every element designed with 8-bit gaming aesthetics
- **Color-Coded Difficulties**: Visual distinction between quest difficulties
- **Immediate Feedback**: Satisfying animations and celebrations
- **Progress Visualization**: Clear display of your growing power

## 🎯 Future Enhancements

Potential features for future versions:

- 🔊 Retro sound effects
- 🏆 Achievement system
- 📊 Statistics and analytics
- 🌙 Daily quests
- 💪 Quest streaks
- 🎨 Character customization
- 🗡️ Equipment and items
- 👥 Social features

## 📱 Platform Support

Currently optimized for:

- ✅ Android
- ✅ iOS
- ✅ Linux (desktop)
- ✅ macOS (desktop)
- ✅ Windows (desktop)
- ✅ Web

## 🤝 Contributing

Contributions are welcome! Feel free to:

- Report bugs
- Suggest new features
- Submit pull requests

## 📄 License

This project is open source and available under the MIT License.

## 🎮 Start Your Quest!

Transform your productivity journey into an epic adventure. Download DoQuest and start leveling up your life today!

---

**Made with ❤️ and Flutter**
