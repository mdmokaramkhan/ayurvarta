# Ayurveda Diet App — Complete Project Context

## 1. Project Overview
This project is a **Comprehensive Cloud-Based Practice Management & Nutrient Analysis Software for Ayurvedic Dietitians**, tailored for Ayurveda-focused diet plans.

**Goal:** Enable dietitians to generate accurate, Ayurveda-compliant diet charts using AI and modern nutritional metrics.  
**Users:** Ayurvedic dietitians, doctors, and patients.

---

## 2. Features

### Core Features
- Patient management: profiles with age, gender, dietary habits, water intake, digestive health, dosha profile, allergies.
- Food database: 8,000+ items with nutrients and Ayurvedic properties.
- AI-powered diet chart generation: nutritionally balanced, recipe-based, Ayurveda-compliant.
- Nutrient tracking and detailed analysis.

### Additional Features
- 🔒 Security & Compliance: HIPAA / local laws, encrypted storage, audit logs.
- 🎨 UX: Clean, intuitive, customizable interface.
- 🔗 Integration: HIS/EHR support.
- 📱 Mobile support: tablet/phone responsive.
- 📝 Reporting: printable diet charts.
- 🔔 In-app notifications: reminders, alerts.

---

## 3. Flutter App Setup
- State management: **Provider**
- Local storage: Hive / SharedPreferences (encrypted for PHI)
- Notifications: flutter_local_notifications
- API integration: backend + AI diet generation
- PDF generation: diet charts for patients
- Environment: Flutter SDK, Android/iOS setup, main.dart entry point

---

## 4. Utility Files (/utils)
- **constants.dart**: Colors, strings, app-wide constants
- **validators.dart**: Email, password, name validation
- **formatters.dart**: Date, time, text formatting
- **helpers.dart**: SnackBar, BMI calculation, rounding, other helpers

---

## 5. AI Diet Generation
- **Input:** Patient profile (dosha, allergies, preferences, calories, macros)
- **Process:**
  1. Filter foods by preferences and dosha suitability
  2. Score foods by Ayurvedic rules
  3. Optimize for calories/macros and Ayurveda score
  4. Generate meal plans (recipe-based)
- **Output:** Meal-wise diet charts with nutrients and Ayurvedic rationale

---

## 6. Backend & API
- Serve all data: patients, foods, diet charts, notifications
- AI diet generation API
- Role-based authentication: Admin, Dietitian, Physician, Patient
- Secure communication: HTTPS/TLS, certificate pinning
- Audit logs, consent flags, data deletion compliant with HIPAA/local laws

---

## 7. In-App Notifications
- Local notifications for reminders, alerts, updates
- Notification provider manages state
- Notification service handles scheduling, display, and click actions
- Can integrate with backend for push notifications in future

---

## 8. Security & Compliance
- Encryption for local storage (Hive with secure key)
- HTTPS/TLS with certificate pinning for API calls
- Role-based access control
- Logging and auditing of all PHI access
- Compliance with HIPAA or local health data regulations

---

## 9. Summary
This markdown file provides a **single-source-of-truth** for all project aspects:  
- Features and additional functionality  
- Flutter app setup and folder structure  
- AI diet generation logic  
- Backend and API structure  
- Notifications and utils  
- Security and compliance