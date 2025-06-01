# FixFinder Frontend Setup

## Project Overview

This is the Flutter-based frontend for the FixFinder application. It provides the user interface for customers and technicians to interact with the platform, including searching for services, managing orders, and real-time chat. This application is designed to be run as a web application, but Flutter also supports building for mobile and desktop platforms.

## Prerequisites

-   **Flutter SDK:**
    -   The latest stable version of Flutter is recommended. This project uses Flutter version 3.0.1 or higher (as specified in `pubspec.yaml`: `sdk: '>=3.0.1 <4.0.0'`).
    -   Follow the official Flutter installation guide for your operating system: [Flutter Installation Guide](https://docs.flutter.dev/get-started/install)
-   **Configured IDE:**
    -   An IDE like Visual Studio Code (with the Flutter extension) or Android Studio (with the Flutter and Dart plugins) is recommended.
-   **Web Browser:**
    -   A modern web browser (like Chrome, Firefox, Edge, Safari) is required for running the web version.

## Setup Instructions

1.  **Clone the Repository (if not already done):**
    If you haven't cloned the main project repository yet:
    ```bash
    git clone https://github.com/Arnie1x/fixconnect.git
    ```

2.  **Navigate to the Frontend Directory:**
    ```bash
    cd fixconnect/frontend
    ```
    If you are already in the root of the project, just `cd frontend`.

3.  **Install Dependencies:**
    Run the following command to fetch all the necessary Flutter packages defined in `pubspec.yaml`:
    ```bash
    flutter pub get
    ```

## Configuration

### Backend API URL

The frontend needs to know the URL of the backend API to function correctly. This is configured in the `frontend/lib/api/api.dart` file.

Open `frontend/lib/api/api.dart` and locate the following line:

```dart
final serverBaseUrl = 'http://127.0.0.1:8000';
```

-   By default, this is set to `http://127.0.0.1:8000`, which is the standard address for a locally running Django development server.
-   If your backend is running on a different host or port, you **must** update this `serverBaseUrl` variable accordingly. For example, if your backend API is hosted at `https://api.example.com`, you would change it to:
    ```dart
    final serverBaseUrl = 'https://api.example.com';
    ```
-   **Note:** The various API methods in this file (e.g., `getData`, `postData`) append specific endpoint routes to this `serverBaseUrl`. Ensure that `serverBaseUrl` points to the base of your Django API (e.g., where `auth/`, `chat/`, etc. paths are accessible).

## Running the Application

To run the Flutter application:

1.  **Ensure a device is selected:**
    -   For web: `flutter devices` should show `chrome (web)    • web-javascript • Chrome Tools • Google Chrome` or similar. You can select it using `flutter device -d chrome`.
    -   For mobile: Ensure an emulator is running or a physical device is connected. `flutter devices` will list available devices.
    -   For desktop: Ensure you have set up Flutter for desktop development for your OS.

2.  **Run the application:**
    ```bash
    flutter run
    ```
    -   To run specifically for web (if multiple platforms are configured):
        ```bash
        flutter run -d chrome
        ```
    -   This command will build and launch the application on the selected device/platform. For web, it will typically open in your default browser, and the console will display the local URL (e.g., `http://localhost:<some_port>`).

## Key Packages Used

This project utilizes several Flutter packages to provide its functionality. Some of the key ones include:

-   **`flutter/material.dart` (from Flutter SDK):** For Material Design widgets and UI components.
-   **`get: ^4.6.5`:** A powerful and lightweight package for state management, dependency injection, and route management (though Beamer is also used for routing).
-   **`beamer: ^1.5.3`:** Handles routing and navigation within the application, allowing for a flexible and declarative approach to defining navigation paths.
-   **`web_socket_channel: ^2.4.0`:** Used for establishing and managing WebSocket connections, essential for real-time chat functionality with the backend.
-   **`get_storage: ^2.1.1`:** A simple and fast key-value storage solution, used for persisting small amounts of data locally (e.g., authentication tokens, user preferences).
-   **`jwt_decoder: ^2.0.1`:** Helps in decoding JSON Web Tokens (JWTs) received from the backend for authentication purposes.
-   **`google_fonts: ^4.0.3`:** For easily using a wide variety of fonts from Google Fonts.
-   **`intl: ^0.17.0`:** Provides internationalization and localization facilities, useful for formatting dates, numbers, and messages.
-   **`bot_toast: ^4.0.3`:** A versatile package for displaying various types of toasts and notifications.

Refer to the `pubspec.yaml` file for a complete list of dependencies.

---

Happy Coding!
