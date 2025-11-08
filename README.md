# Hostel Outpass Manager

Hostel Outpass Manager is a Flutter-based mobile application designed to streamline the process of managing outpass requests for students and wardens. The app features separate portals for students and wardens, ensuring a smooth and efficient workflow.

## Features

### Student Portal
- **Login**: Secure login for students.
- **Dashboard**: Overview of outpass requests and status.
- **Apply for Outpass**: Submit new outpass requests.
- **Outpass Status**: Track the status of submitted requests.
- **Profile**: View and manage student profile details.

### Warden Portal
- **Login**: Secure login for wardens.
- **Dashboard**: Overview of pending and approved outpass requests.
- **Outpass Details**: Review and approve/reject student outpass requests.

## Project Structure

The project follows a layered architecture for scalability and maintainability:

```
lib/
┣ main.dart                      → App entry, routes setup
┣ core/                          → Constants, themes, utilities
┃ ┣ constants/                   → App-wide constants (e.g., colors, sizes)
┃ ┣ themes/                      → Light and dark theme configurations
┃ ┗ routes/                      → App routes and navigation logic
┣ models/                        → Data classes (e.g., User, Outpass)
┣ services/                      → API services (to connect backend later)
┣ providers/                     → State management (using Provider)
┣ widgets/                       → Reusable widgets (e.g., buttons, cards)
┣ screens/                       → UI screens for students and wardens
┃ ┣ student/                     → Student-specific screens
┃ ┗ warden/                      → Warden-specific screens
```

## Theming

- **Primary Color**: #1E88E5
- **Accent Color**: #1565C0
- **Background Color**: #F3F6FA
- **Fonts**: Poppins or Nunito
- **UI Elements**: Rounded buttons, card shadows, consistent padding
- **Light/Dark Theme**: Toggle support included

## Navigation

- **Named Routes**: Centralized route management in `AppRoutes`.
- **Splash Screen**: Initial screen that decides navigation based on authentication state.

## Getting Started

### Prerequisites
- Flutter SDK installed
- Android Studio or Visual Studio Code

### Installation
1. Clone the repository:
   ```bash
   git clone <repository-url>
   ```
2. Navigate to the project directory:
   ```bash
   cd hostel_outpass_manager
   ```
3. Fetch dependencies:
   ```bash
   flutter pub get
   ```

### Running the App
1. Run the app on an emulator or physical device:
   ```bash
   flutter run
   ```

### Testing
Run the widget tests:
```bash
flutter test
```

## Contribution

Contributions are welcome! Feel free to open issues or submit pull requests.

## License

This project is licensed under the MIT License. See the LICENSE file for details.

---

## Author

Hardik Ajmeriya

---

Happy coding!
