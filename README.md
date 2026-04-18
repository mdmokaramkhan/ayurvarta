<div align="center">

# 🌿 Ayurvarta

**Your Ayurvedic diet companion — built with Flutter.**

*Balance wellness, diet, and dosha-aware guidance in one place.*

<br/>

</div>

---

## ✨ What is this?

**Ayurvarta** is a mobile app for people who want Ayurveda-inspired support around food and lifestyle. Whether you are tracking your own journey or helping others as a practitioner, the UI is split so each role gets the tabs and tools that matter to them.

> *“Your Ayurvedic Diet Companion”* — tagline and shared styling live in `lib/utils/constants.dart`.

---

## 🧭 What you can do here

| | |
|:---|:---|
| 🏠 **Two home modes** | **Users** get Home, Assessment, Diet, Wellness, and Profile. **Practitioners** get Dashboard, Patients, Diet plans, Analytics, and Profile. |
| 🪷 **Onboarding & checks** | Walk through onboarding and assessments so the experience can reflect your wellness context. |
| 🔐 **Sign in** | Login flow for authenticated access to the app. |
| 📹 **Live consults** | Video calls powered by **Agora** — permissions are handled for you via `permission_handler`. |
| ✅ **Tasks & goals** | `TaskService` and `GoalService` keep things in sync with **Provider**, with **SharedPreferences** for persistence. |
| 🎨 **Looks & feel** | Light and dark themes, Ayurveda-inspired palette, dosha-related accents — respects **system** light/dark by default. |
| 🌐 **Networking** | `http` client for integrating remote features and services. |

---

## 🛠 Tech stack

```
Flutter · Dart ^3.9.2
```

| Piece | Package / note |
|------|----------------|
| UI framework | Flutter |
| State | `provider` |
| Typography | `google_fonts` |
| Video | `agora_rtc_engine` |
| Device permissions | `permission_handler` |
| Local storage | `shared_preferences` |
| Networking | `http` |

---

## 📋 Before you run

**Flutter** — [Install Flutter](https://docs.flutter.dev/get-started/install) and use a SDK compatible with **Dart `^3.9.2`**.

---

## 🚀 Run locally

Open a terminal in the project folder, then:

```bash
flutter pub get
flutter run
```

Pick a device with:

```bash
flutter devices          # list devices
flutter run -d <id>      # run on one of them
```

---

## 📁 Where things live

```
lib/
├── main.dart              # Entry, providers, theme, routes
├── home_screen.dart       # Bottom nav: user vs practitioner
├── screens/               # Onboarding, auth, user, practitioner, consultation…
├── services/              # Tasks, goals, etc.
├── theme/                 # Themes and extensions
└── utils/constants.dart   # App name, strings, colors, and shared config
```

---

---

<div align="center">

**Made with care for clarity and calm UX — like the subject itself.** 🌱

</div>
