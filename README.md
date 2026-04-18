<div align="center">

# 🌿 Ayurvarta

**Your Ayurvedic diet companion — built with Flutter.**

*Balance wellness, diet, and dosha-aware guidance in one place.*

<br/>

</div>

---

## ✨ What is this?

**Ayurvarta** is a mobile app for people who want Ayurveda-inspired support around food and lifestyle. Whether you are tracking your own journey or helping others as a practitioner, the UI is split so each role gets the tabs and tools that matter to them.

> *“Your Ayurvedic Diet Companion”* — tagline lives in `lib/utils/constants.dart` alongside colors and API settings.

---

## 🧭 What you can do here

| | |
|:---|:---|
| 🏠 **Two home modes** | **Users** get Home, Assessment, Diet, Wellness, and Profile. **Practitioners** get Dashboard, Patients, Diet plans, Analytics, and Profile. |
| 🪷 **Onboarding & checks** | Walk through onboarding and assessments so the experience can reflect your wellness context. |
| 🔐 **Sign in** | Login flow wired toward the API endpoints defined in app constants (hook up your backend when you are ready). |
| 📹 **Live consults** | Video calls powered by **Agora** — permissions are handled for you via `permission_handler`. |
| ✅ **Tasks & goals** | `TaskService` and `GoalService` keep things in sync with **Provider**, with **SharedPreferences** for persistence. |
| 🎨 **Looks & feel** | Light and dark themes, Ayurveda-inspired palette, dosha-related accents — respects **system** light/dark by default. |
| 🌐 **API-ready** | `http` client with a central base URL and routes for auth, patients, diet charts, foods, and AI helpers (see config below). |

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

1. **Flutter** installed — [official install guide](https://docs.flutter.dev/get-started/install) — use a SDK that matches **Dart `^3.9.2`**.
2. **Video calls** — For real Agora sessions you will need valid app credentials and the usual Android/iOS permission and key setup from Agora’s docs.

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

## ⚙️ Configuration (good to know)

**API** — Base URL and paths sit in `ApiConfig` inside `lib/utils/constants.dart` (example base: `https://api.ayurvarta.com`). Swap these for staging or production when you deploy.

**Video route** — Consultations use `/video_call` and pass booking / meeting data into `ConsultationVideoCallScreen`. Align your Agora app ID and token flow with whatever your backend issues.

---

## 📁 Where things live

```
lib/
├── main.dart              # Entry, providers, theme, routes
├── home_screen.dart       # Bottom nav: user vs practitioner
├── screens/               # Onboarding, auth, user, practitioner, consultation…
├── services/              # Tasks, goals, etc.
├── theme/                 # Themes and extensions
└── utils/constants.dart   # Name, strings, colors, API config
```

---

## 📦 Publishing

This repo is set up as a **private** app (`publish_to: 'none'` in `pubspec.yaml`), not as a published package.

---

## 💡 Need Flutter basics?

The [Flutter documentation](https://docs.flutter.dev/) has tutorials, widget samples, and API references if you are new or brushing up.

---

<div align="center">

**Made with care for clarity and calm UX — like the subject itself.** 🌱

</div>
