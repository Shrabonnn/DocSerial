<div align="center">

<img src="docs/screenshots/app-icon.png" alt="DocSerial logo" width="96" />

# DocSerial

### Book a doctor's serial from home. Follow the queue live. Walk in when it's your turn.

A hospital appointment and live-queue app for **patients** and **front-desk staff**, built with Flutter.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.12-0175C2?logo=dart&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-MVVM-0E5A4A)
![State](https://img.shields.io/badge/State-Provider-7B61FF)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-3DDC84)
![Theme](https://img.shields.io/badge/Theme-Light%20%7C%20Dark-14231F)

[Demo](#-demo) · [Screenshots](#-screenshots) · [Features](#-features) · [How the queue works](#-how-the-live-queue-works) · [Architecture](#-architecture) · [Getting started](#-getting-started)

</div>

---

## 📖 About

In many hospitals, patients take a **serial** for a doctor and then wait for hours in a crowded corridor without knowing when they will be called. **DocSerial** moves that wait out of the hospital.

| Who | What they do in the app |
|---|---|
| 🧑 **Patient** | Finds a doctor, books a serial for themselves or a family member, follows the queue live from anywhere, and walks in when the app says it's their turn. |
| 🩺 **Front-desk staff (Admin)** | Runs each doctor's session from a phone: starts it, calls the next patient, adds walk-ins, marks no-shows, delays or cancels, and watches the day's numbers. |
| 👑 **Super admin** | Everything an admin does, plus staff invitations, queue rules and the hospital's details. |

One app, two experiences: the account's role decides whether the patient side or the admin side opens after login.

---

## 🎬 Demo

<!--
  Full demo video: on GitHub, open this README → Edit → delete the line below → drag your .mp4 here.
  GitHub uploads it and puts a https://github.com/user-attachments/assets/... link in its place.
-->

https://github.com/user-attachments/assets/REPLACE-WITH-YOUR-VIDEO-LINK

| Booking a serial | Live queue → "It's your turn" | Running the queue (admin) |
|:---:|:---:|:---:|
| <img src="docs/gifs/booking-flow.gif" width="230" alt="Booking flow" /> | <img src="docs/gifs/live-queue.gif" width="230" alt="Live queue" /> | <img src="docs/gifs/admin-queue-control.gif" width="230" alt="Admin queue control" /> |

---

## 📱 Screenshots

### Patient

| Home | Doctors | Doctor detail | Confirm booking |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/patient/01-home.png" width="200" alt="Home" /> | <img src="docs/screenshots/patient/02-doctors.png" width="200" alt="Doctors" /> | <img src="docs/screenshots/patient/03-doctor-detail.png" width="200" alt="Doctor detail" /> | <img src="docs/screenshots/patient/04-confirm-booking.png" width="200" alt="Confirm booking" /> |

| Booking confirmed | Live queue | It's your turn | My bookings |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/patient/05-booking-confirmed.png" width="200" alt="Booking confirmed" /> | <img src="docs/screenshots/patient/06-live-queue.png" width="200" alt="Live queue" /> | <img src="docs/screenshots/patient/07-your-turn.png" width="200" alt="It's your turn" /> | <img src="docs/screenshots/patient/08-my-bookings.png" width="200" alt="My bookings" /> |

| Profile | My profile | Notifications | Dark mode |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/patient/09-profile.png" width="200" alt="Profile" /> | <img src="docs/screenshots/patient/10-my-profile.png" width="200" alt="My profile" /> | <img src="docs/screenshots/patient/11-notifications.png" width="200" alt="Notifications" /> | <img src="docs/screenshots/patient/12-home-dark.png" width="200" alt="Home in dark mode" /> |

### Admin

| Today | Live now | Queue control | Manage |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/admin/01-today.png" width="200" alt="Today" /> | <img src="docs/screenshots/admin/02-live-now.png" width="200" alt="Live now" /> | <img src="docs/screenshots/admin/03-queue-control.png" width="200" alt="Queue control" /> | <img src="docs/screenshots/admin/04-manage.png" width="200" alt="Manage" /> |

| Weekly schedule | Reports | Staff | Hospital details |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/admin/05-weekly-schedule.png" width="200" alt="Weekly schedule" /> | <img src="docs/screenshots/admin/06-reports.png" width="200" alt="Reports" /> | <img src="docs/screenshots/admin/07-staff.png" width="200" alt="Staff" /> | <img src="docs/screenshots/admin/08-hospital-details.png" width="200" alt="Hospital details" /> |

---

## ✨ Features

### 🧑 Patient

**Account**
- Sign up and log in with email; reset a forgotten password with a 6-digit code sent by email
- Short onboarding, then a first profile (name, phone, date of birth, gender)
- **Family profiles**: book for yourself, a parent, a spouse or a child — up to 10 people per account
- **Past walk-in visits** that the front desk recorded with your phone number are found on sign-up and can be added to your account
- **My profile**: photo, name, phone, date of birth, gender, and optional address, blood group, emergency contact and health notes — add them now or any time later

**Finding a doctor**
- Home shows the hospital's name, your next serial, doctors sitting today, departments and popular doctors
- Search by doctor name, specialty or department
- Browse a department and filter by **any day, today, tomorrow or this week**
- Doctor page with fee, experience, room, average minutes per patient and every open session with serials left

**Booking**
- Pick a session → pick the patient → confirm, with a clear **"you can change until …"** note
- **Session filled up while you were confirming?** The app shows the doctor's next free session and books it in one tap
- **Already booked for that person?** You're told right away and taken to My bookings
- Reschedule to another session of the same doctor (a new serial is issued, the old one is freed for someone else)
- Cancel before the cut-off; after the cut-off the app explains why it can't be changed
- My bookings with **Upcoming** and **Past** tabs and a status badge on each serial

**Visit day**
- **Live queue**: now serving, patients ahead of you, an estimated time range, doctor delays
- Switch between your own and your family members' serials in the same session
- **"It's your turn"**: a full-screen amber call with a countdown to tap **I'm here**
- **Missed your turn?** You are moved to the end of the queue, with an **I'm at the hospital** button

**Everything else**
- Notifications inbox: booking confirmed, reminders, turn near, delays, cancellations, schedule changes — tap one to open the right page
- Hospital name on Home; tap it for the address, phone numbers and map link
- Change password, light / dark / system theme (one tap from Home), delete account

### 🩺 Front-desk staff (Admin)

- **Today**: the hospital's name, the day's stats (booked, seen, walk-ins, no-shows) and every session with its state
- **Live now**: all running sessions, filtered by what needs action
- **Queue control** for one session:
  - start the session, call the next patient, mark **present**, **done**, **skip** or **no-show**
  - add a **walk-in** patient, **delay** the session, **cancel** it with patients notified
  - ending with patients still waiting asks for confirmation first
- **Manage** doctors and departments: add, edit, photo, featured on Home, **hide from patients**, delete with **undo**, move doctors between departments
- **Weekly schedules** and **leave days** — sessions are created from them automatically
- **Reports** for the last 7 or 30 days or a custom date range
- My profile (photo, name), change password, theme

### 👑 Super admin

- **Invite staff** by email with a 6-digit code (valid for 3 days); resend, cancel, turn access off and on
- **Queue rules** for the whole hospital (see below)
- **Hospital details**: name, front-desk and emergency phones, email, address and Google Maps link — shown to patients and at the top of the admin dashboard

---

## ⏱ How the live queue works

| Rule | Default | What it means |
|---|---|---|
| Booking window | 7 days | Patients can book from today up to a week ahead |
| Cancel cut-off | 2 hours | Cancel or reschedule until 2 hours before the session starts |
| Turn near | 3 ahead | "Your turn is near" when 3 patients are ahead |
| Confirm time | 3 minutes | Time to tap **I'm here** after being called |
| Missed turns | 2 | Not confirming moves the patient to the end of the queue; after 2 misses the booking becomes a no-show |

The super admin can change every rule from **Queue rules**.

**Estimated time.** Each doctor starts with an average minutes-per-patient set by the admin. After five real consultations the app uses the doctor's actual average instead. The estimate is shown as a range rounded to 5 minutes, slightly wider on the late side, because doctors run late more often than early. If the doctor is delayed, the range moves with the new start time.

**Updates.** The live queue refreshes every 30 seconds, every 10 seconds when the patient's turn is close, pauses while the app is in the background and refreshes as soon as it comes back.

---

## 🏗 Architecture

The app follows **MVVM** with **Provider** in a layer-first structure. Each layer only talks to the one below it, so screens never call the API directly.

```mermaid
flowchart LR
    V["View<br/>screens · widgets"] -->|user actions| VM["ViewModel<br/>ChangeNotifier"]
    VM -->|notifyListeners| V
    VM --> R["Repository<br/>abstract + Impl"]
    R --> M["Model<br/>fromJson / toJson"]
    R --> C["ApiClient<br/>http"]
    C -->|HTTPS · JWT| API[("REST API")]
    C -. 401 .-> T["TokenStorage<br/>refresh once · retry"]
```

| Layer | Folder | Responsibility |
|---|---|---|
| **View** | `lib/view/` | Screens and screen-only widgets. No business logic and no API calls. |
| **ViewModel** | `lib/viewmodel/` | Screen state and actions. Every ViewModel extends `BaseViewModel` (`loading`, `error`, `run()`). App-wide ones live in `main.dart`; screen-only ones are created inside their screen. |
| **Repository** | `lib/data/repository/` | One abstract class and one `Impl` per feature. Converts JSON into models and caches data that rarely changes (hospital details, queue rules). |
| **Model** | `lib/data/model/` | Immutable data classes with safe JSON parsing (`JsonRead`). |
| **Core** | `lib/core/` | `ApiClient`, `ApiException`, error codes, connectivity, secure token storage, navigation and session events. |

### 🌐 Built for real networks

| Situation | What the app does |
|---|---|
| **First load** | Skeleton placeholders; after 8 seconds a note that the server may be waking up |
| **Load fails** | An error view that matches the cause: no internet, timeout, server error or expired session, each with **Retry** |
| **Nothing to show** | A designed empty state with a next step (e.g. "Find a doctor") |
| **Refresh fails, data already on screen** | The old data stays, with a thin *"Couldn't refresh · showing the last data"* bar |
| **Back online** | Failed loads run again automatically |
| **Access token expired** | One shared refresh for all waiting requests, then each request is retried once |
| **Session really expired** | A "session expired" sheet asks to log in again; all user data is cleared |
| **Account turned off by the hospital** | The user is signed out with a clear message |
| **Button action fails** | A snackbar with the reason; the page stays as it was |
| **Form errors from the server** | Shown under the matching text field |
| **Business rules** | Handled by error **code**, never by message text: `SESSION_FULL`, `DUPLICATE_BOOKING`, `CUTOFF_PASSED`, `PROFILE_HAS_BOOKINGS`, `QUEUE_NOT_EMPTY` and more |
| **Slow server start** | Requests wait up to 60 seconds (120 for photo uploads) |

---

## 🧰 Tech stack

| Area | Packages / tools |
|---|---|
| Framework | Flutter, Dart 3 |
| State management | `provider` |
| Networking | `http`, `http_parser`, `mime` |
| Storage | `flutter_secure_storage` (tokens), `shared_preferences` (settings) |
| Connectivity | `connectivity_plus` |
| Photos | `image_picker` |
| UI | Material 3, `google_fonts`, `shimmer`, a custom design system in `lib/widget/` |
| Dates and locale | `intl`, `flutter_localizations` |
| API | REST (Node.js · Express · MongoDB), JWT access and refresh tokens |

---

## 📂 Project structure

```text
lib/
├── core/
│   ├── navigation/          # NavigationService (global navigator key)
│   ├── network/             # ApiClient · ApiException · ApiErrorCode · ConnectivityService · SessionEvents
│   └── storage/             # TokenStorage (secure) · AppPrefs (theme, onboarding)
├── data/
│   ├── model/               # auth · profile · catalog · booking · queue · notification · account · info · admin
│   └── repository/          # auth · account · profile · catalog · booking · notification · admin
├── res/
│   └── app_url.dart         # every API endpoint + ApiEnv (live / emulator)
├── routes/                  # RoutesName · Routes.generateRoute · after-login redirects
├── utils/                   # formatters (Fmt) · sizes · theme · date & photo pickers
├── view/
│   ├── welcome_screen/      # onboarding
│   ├── auth/                # login · sign-up · first profile · family · reset password
│   ├── home/  doctors/  bookings/  queue/  notifications/
│   ├── profile/  account/   # profile tab · my profile · family · password · theme · past visits
│   └── admin/               # today · queue · manage · reports · settings · staff
├── viewmodel/               # one folder per feature + BaseViewModel + session reset
├── widget/                  # AsyncView · skeletons · buttons · cards · sheets · avatars
└── main.dart                # providers, theme, session events
```

---

## 🚀 Getting started

### Requirements
- Flutter SDK with Dart **3.12** or newer (`flutter --version`)
- Android Studio or VS Code with the Flutter extension
- An Android emulator or a phone with USB debugging on

### Run

```bash
git clone https://github.com/Shrabonnn/DocSerial.git
cd DocSerial
flutter pub get
flutter run
```

The app uses the live API by default. On the free hosting plan the server sleeps when idle, so the first request after a quiet period can take up to a minute.

### Point the app at a local server

In `lib/res/app_url.dart`:

```dart
static const ApiEnv _env = ApiEnv.emulator; // Android emulator → http://10.0.2.2:3000
```

A real phone on the same Wi-Fi needs the computer's LAN IP instead, for example `http://192.168.0.105:3000`.

### Try both sides

- **Patient:** create an account from the app.
- **Admin:** log in with a staff account, or ask the super admin to invite your email from **Profile → Staff and invitations**, then accept the 6-digit code in the app.

### Release build

```bash
flutter build apk --release
# build/app/outputs/flutter-apk/app-release.apk
```

---

## 🔐 Security

- Access tokens last **60 minutes** and are refreshed silently in the background.
- A login lasts **30 days** for patients and **7 days** for staff without opening the app; every use starts the count again.
- Tokens are stored with `flutter_secure_storage` (Android Keystore / iOS Keychain), never in plain preferences.
- Changing the password signs out every other phone; logging out ends the session everywhere.
- Hidden doctors, staff actions and hospital settings are enforced by the API by role, not just hidden in the app.

---

## 👤 Author

**Taufiqul Islam** · [@Shrabonnn](https://github.com/Shrabonnn)

If you find this project useful, a ⭐ on the repository is appreciated.
