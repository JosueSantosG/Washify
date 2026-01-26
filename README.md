# WashApp MVP

This is a Flutter MVP for a Car Wash application with two roles: Client and Washer.
It uses a completely mocked backend implementation to simulate server latency and logic, ensuring the UI and Domain logic are ready for a real API integration.

## Features

*   **Role-based Architecture:** Distinct flows for Clients and Washers.
*   **Mock Backend:** Simulated latency and database using in-memory lists.
*   **Clean Architecture:** Strict separation of concerns (Domain, Data, Presentation).
*   **Map Integration:** Uses `google_maps_flutter` for high-quality map rendering.
*   **State Management:** Uses `Provider` for simple and effective state management.

## Getting Started

1.  Ensure you have Flutter installed.
2.  **Configure Google Maps API Key**: See `SETUP_GOOGLE_MAPS.md`.
3.  Get dependencies:
    ```bash
    flutter pub get
    ```
4.  Run the app:
    ```bash
    flutter run
    ```

## Credentials (Mock)

*   **Client:** `cliente@test.com` / `password`
*   **Washer:** `lavador@test.com` / `password`

(Use the "Fill Client" / "Fill Washer" buttons on the login screen for quick access)

## Architecture

The project follows Clean Architecture principles:

*   **lib/domain**: Contains Entities (Models) and Repository Interfaces. Pure Dart code, no external dependencies (except essential types).
*   **lib/data**: Contains the implementation of Repositories and DataSources. Currently uses `MockDataSource`.
*   **lib/presentation**: Contains UI (Screens, Widgets) and State Management (Providers).

## How to replace Mock Data with Real API

To transition this MVP to a production app with a real backend (e.g., REST API), follow these steps:

1.  **Create a new DataSource:**
    Create a file `lib/data/datasources/remote_data_source.dart`. Use `http` or `dio` to make real network requests to your API.
    ```dart
    class RemoteDataSource {
       final Dio _client;
       // ... methods calling your API endpoints
    }
    ```

2.  **Update Repositories:**
    Modify `lib/data/repositories/mock_auth_repository.dart` (rename to `AuthRepositoryImpl`) and others.
    Instead of injecting `MockDataSource`, inject your new `RemoteDataSource`.

    ```dart
    class AuthRepositoryImpl implements AuthRepository {
      final RemoteDataSource _remoteDataSource;
      // ... map API responses to Domain Entities
    }
    ```

3.  **Update Dependency Injection (main.dart):**
    In `lib/main.dart`, initialize your `RemoteDataSource` and the updated Repositories.

    ```dart
    void main() {
      final remoteDataSource = RemoteDataSource(baseUrl: 'https://api.washapp.com');
      final authRepository = AuthRepositoryImpl(remoteDataSource);
      // ...
    }
    ```

**Note:** The UI (Presentation Layer) and Domain Layer do NOT need to change. They communicate via the Repository Interfaces, which remain stable.

## Constraints & Security

*   **No Real-time Tracking:** Location is only shown statically or locally.
*   **Privacy:** Washer location is only revealed to the client as a static point. Washer only sees Client location when navigating.
