# Blueprint

## Overview

This document outlines the structure and features of the Flutter authentication application.

## Project Structure

The project is structured using a feature-first approach, with separate directories for `auth` and `home`. The `auth` feature is further divided into `data`, `domain`, and `presentation` layers.

### Authentication (`auth`)

*   **Domain:** Contains the core business logic, including entities, repositories, and use cases.
    *   `entities/user.dart`: Defines the `User` entity.
    *   `repositories/auth_repository.dart`: Defines the contract for authentication-related data operations.
    *   `usecases/`: Contains the use cases for user authentication, such as `login`, `register`, `logout`, `getCurrentUser`, and `isLoggedIn`.
*   **Data:** Implements the repository contract and manages data sources.
    *   `models/user_model.dart`: A concrete implementation of the `User` entity.
    *   `datasources/auth_datasource.dart`: An abstract class for authentication data sources.
    *   `auth_repository_impl.dart`: The implementation of the `AuthRepository`.
*   **Presentation:** Contains the UI components for authentication.
    *   `login_screen.dart`: The login screen.
    *   `register_screen.dart`: The registration screen.

### Home (`home`)

*   **Presentation:** Contains the UI for the home screen.
    *   `home_screen.dart`: The main screen after a user logs in.

## Routing

Routing is handled by the `go_router` package. The following routes are defined in `lib/main.dart`:

*   `/login`: The login screen.
*   `/register`: The registration screen.
*   `/`: The home screen.
