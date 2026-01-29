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

### Installation

1. Clone the repository:

```bash
git clone <repository-url>
cd do_quest
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the app:

```bash
flutter run
```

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
