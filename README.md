# EduManage

An assistant app for teachers. It keeps students, exam results, schedules, notes and teaching files in one place. Built with Flutter and Firebase.

<p>
  <img src="docs/screenshots/home.webp" width="240" alt="Home screen with the next lessons">
  <img src="docs/screenshots/home-dark.webp" width="240" alt="The same home screen in dark mode">
  <img src="docs/screenshots/schedule.webp" width="240" alt="Schedule grouped by day">
  <img src="docs/screenshots/details.webp" width="240" alt="Exam results of one student">
</p>

*Shown with sample data.*

## Features

- **Home:** the next lesson, the lessons after it, and counts of students and notes
- **Students:** add students by stage, search by name, and record exam results with the grade and maximum mark
- **Schedule:** add and edit lessons with their subject, date, time and type
- **Notes:** write and update notes
- **Files:** upload PDF, JPG and PNG files to the cloud, open them in the app, and print PDFs
- **Light and dark themes:** both designed for every screen
- **Account:** sign up with email verification, log in, and reset a forgotten password

## Built with

| Area | Tools |
| :-- | :-- |
| App | Flutter, Dart |
| State management | Bloc / Cubit |
| Backend | Firebase Authentication, Cloud Firestore, Firebase Storage |
| Local storage | Shared Preferences |
| Files and printing | file_picker, printing, pdf |
| UI | google_fonts (Bricolage Grotesque) |

## Project structure

```
lib/
├── cubit/       # App state and Firestore operations
├── model/       # Student, schedule, note and user models
├── modules/     # Screens: authentication, students, schedule, notes, files, settings
└── shared/      # Theme, reusable widgets and local cache
```

## Run it locally

You need a Flutter version that includes Dart 3.10 or later, and your own Firebase project.

1. Clone the project and install the packages:

   ```bash
   git clone https://github.com/alaamorsi/EduManage.git
   cd EduManage
   flutter pub get
   ```

2. Run `flutterfire configure` to connect your Firebase project. Turn on Email/Password authentication, Cloud Firestore and Storage.
3. Run the app with `flutter run`, or the widget tests with `flutter test`.

## Author

**Alaa Morsy Fathy**, Flutter Developer · [GitHub](https://github.com/alaamorsi) · [LinkedIn](https://www.linkedin.com/in/alaa-morsy-fathy)
