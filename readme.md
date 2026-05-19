
# GoodLift 🏋️‍♂️

**GoodLift** is a native iOS app designed for serious lifters and powerlifting athletes to **track their best lifts, monitor progress, and celebrate achievements** — all through a clean, intuitive experience built with UIKit.

---

## ✨ Why "GoodLift"?

In powerlifting competitions, a **"Good Lift"** refers to a successful attempt judged by the referees — typically signified by three white lights.  
The name **GoodLift** represents **achievement, accuracy, and the spirit of continuous improvement**.

GoodLift is not just about recording numbers.  
It is about recognizing every success, small or big, and pushing towards your personal records (PRs) with clear, meaningful feedback.

---

## 📱 Screenshots & App Flow

| Launch Screen | Welcome Screen | Main Tab Bar |
|:---:|:---:|:---:|
| Animated plate loading | Barbell welcome with slogan | Home · History · Settings |

---

## 🚀 Key Features

- **Lift Tracking** — Record individual lift attempts by date and category (Squat, Bench Press, Deadlift).
- **Auto Calculation** — Automatically compute best lifts per day and total strength score.
- **Plate Calculator** — Built-in plate calculator to determine plates needed per side for any target weight (supports 25kg, 20kg, 15kg, 10kg, 5kg, 2.5kg, 1kg, 0.5kg plates).
- **History & Progress** — View historical progress and personal records visually.
- **Achievements** — Celebrate milestones with badges and success animations.
- **Dark / Light Mode** — Fully adaptive design for both themes.
- **Localization** — Supports English 🇬🇧 and Vietnamese 🇻🇳.

---

## 🛠 Tech Stack

| Technology | Usage |
|---|---|
| **UIKit** | Programmatic UI (no Storyboards for main screens) |
| **CoreData** | Offline persistence of lift history |
| **MVVM** | Architecture pattern — clean separation of concerns |
| **Auto Layout** | Fully constraint-based, responsive layouts |
| **Localization** | `NSLocalizedString` with `.lproj` bundles |

---

## 🎨 Design System

GoodLift's color palette is crafted to resonate with the energy of lifting:

| Token | Light | Dark | Meaning |
|---|---|---|---|
| **Primary** | `#1B1F3B` | `#1B1F3B` | Strength & focus |
| **Accent** | `#D7263D` | `#D7263D` | Power & intensity |
| **Success** | `#FFC857` | `#FFC857` | Achievement & milestones |
| **Background** | `#FFFFFF` | `#121212` | Clean canvas |
| **Secondary BG** | `#F2F2F7` | `#1E1E1E` | Card surfaces |
| **Text Primary** | `#1B1F3B` | `#FFFFFF` | Main content |
| **Text Secondary** | `#4B4B4B` | `#BBBBBB` | Supporting text |
| **Border** | `#C6C6C8` | `#2C2C2E` | Dividers |

---

## 📂 Project Structure

```
GoodLift/
├── App/
│   └── AppDelegate.swift              # App entry point
├── Core/
│   └── Extensions/
│       └── String.swift               # Localization helper
├── Scenes/
│   ├── LauchView/                     # Launch screen with plate animations
│   ├── LoadingView/                   # Loading screen with bouncing plates
│   ├── WelcomeView/
│   │   ├── ViewControllers/           # BarbellWelcome & Start VCs
│   │   ├── ViewModels/                # BarbellWelcomeViewModel
│   │   └── Views/                     # PrimaryButtonView
│   ├── HomeView/                      # Main home screen
│   ├── HistoryView/                   # Lift history
│   ├── SettingView/                   # User settings
│   └── TabbarView/                    # Custom tab bar controller
├── Resources/
│   ├── Assets.xcassets/               # Images, colors, app icon
│   ├── en.lproj/Localizable.strings   # English strings
│   └── vi.lproj/Localizable.strings   # Vietnamese strings
├── PlateCount.swift                   # Plate calculator logic
└── Info.plist
```

---

## ⚙️ Requirements

- **iOS** 14.0+
- **Xcode** 15.0+
- **Swift** 5.9+

---

## 🏁 Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/henrytran1803/GoodLift.git
   ```
2. **Open in Xcode**
   ```bash
   cd GoodLift
   open GoodLift.xcodeproj
   ```
3. **Select a simulator or device** and hit **⌘R** to build & run.

> No third-party dependencies — the project uses only Apple frameworks.

---

## 📈 Roadmap

- [ ] Animated achievements for new PRs
- [ ] Swift Charts integration for visualizing lifting progress
- [ ] Export lift history to CSV
- [ ] Advanced analytics and progress forecasting
- [ ] CloudKit sync across devices

---

## 📚 About the Developer

GoodLift is built by athletes, for athletes.  
The mission is simple: **Make progress tangible, training enjoyable, and success visible.**

Created by **Việt Anh Trần** — [GitHub](https://github.com/henrytran1803)

---

## 📄 License

This project is available for personal and educational use. See the repository for details.

---

## 🙌 Join the GoodLift Journey

Every lift matters. Every improvement counts.  
**Track it. Own it. Celebrate it. With GoodLift.**
