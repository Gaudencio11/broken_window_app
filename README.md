# Welcome to Broken Window Project (Janela Quebrada)

## What is this about

**Broken Window (Janela Quebrada)** is a civic technology project inspired by the *Broken Windows Theory*, which suggests that visible signs of disorder and neglect in urban environments contribute to further social decline.

This application provides the population with a digital tool to identify, report, and track urban problems such as:

- Broken streetlights
- Potholes
- Abandoned buildings
- Illegal dumping
- Vandalism
- Public infrastructure damage

The goal of the project is to empower citizens by giving them a structured way to communicate issues to local authorities while promoting transparency and community engagement.

This project consists of:

- 📱 A Flutter mobile application (client)
- ☕ A Java Spring Boot REST API (backend)

---

# Broken Window APP

## Application Architecture

The Broken Window mobile application was built using **Flutter** and follows a structured architecture inspired by the **Model–Service–Controller–View (MSCV)** pattern to ensure scalability, maintainability, and clean separation of concerns.

The project is organized into the following main directories:

- `models/`
- `services/`
- `controllers/`
- `views/`
- `database/`

### 🧱 Model Layer

The `models` directory contains all domain representations used throughout the application.

Each model represents a structured entity such as:

- User
- Report
- Location
- Authentication response

Models are responsible for:

- JSON serialization/deserialization
- Data validation structures
- Mapping API responses into Dart objects

This keeps data handling consistent and centralized.

---

### 🔧 Service Layer

The `services` layer is responsible for communication with the backend API.

It handles:

- HTTP requests (GET, POST, PUT)
- Authentication token storage and injection
- Error parsing
- Response validation

All networking logic is isolated from UI components, ensuring that views remain presentation-focused and free of business logic.

---

### 🎮 Controller Layer

Controllers act as intermediaries between services and views.

They are responsible for:

- Managing application state
- Coordinating API calls
- Processing data before rendering
- Handling user interactions
- Managing loading and error states

This separation improves readability and makes the application easier to test and extend.

---

## 📍 Geolocation and Map Integration

A core feature of Broken Window is location-based urban problem reporting.

The application integrates map services to:

- Retrieve the user's real-time geolocation
- Display reported issues as markers on a map
- Allow users to visually explore nearby problems
- Enable location selection when creating a new report

Each report contains geographic coordinates (latitude and longitude), allowing precise positioning.

Markers are dynamically loaded and rendered on the map based on:

- Current viewport
- Proximity to user
- Relevance score

This map-based visualization enhances user awareness and promotes transparency about urban issues in their surroundings.

---

## 👍👎 Relevance and Irrelevance Mechanics

To improve community-driven moderation, the application includes a **relevance voting system**.

Users can mark posts as:

- Relevant
- Irrelevant

### How It Works

- Each report stores counters for relevant and irrelevant votes.
- Users can vote once per report.
- Votes affect the visibility and prioritization of posts.

### Impact on User Experience

Reports with higher relevance scores:

- Appear more prominently on lists
- Gain higher visibility on the map
- Indicate community-confirmed issues

Reports marked as highly irrelevant:

- May be deprioritized
- Indicate potential spam or outdated issues

This mechanism promotes:

- Community validation
- Reduction of false reports
- Better prioritization of real urban problems

---

## Architectural Benefits

This structured architecture provides:

- Clear separation of concerns
- Scalable code organization
- Easier maintenance
- Improved testability
- Cleaner integration with backend services

The Broken Window APP demonstrates a production-oriented mobile architecture designed for real-world civic engagement.

# Setting Up

The only setting you must do, that for security reasons was removed from public version, is adding the following values in constants.dart

- TOMTOM_API_KEY 
- PROD_URL
