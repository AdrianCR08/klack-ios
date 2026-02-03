# 🎬 Klack – iOS Movie Discovery App

Klack is an iOS movie discovery application built with **SwiftUI**, focused on consuming real-world APIs, clean architecture, and modern iOS development practices.  
The app allows users to explore and browse movies with a smooth and responsive user experience.

This project is being developed as a **portfolio-quality iOS application**, emphasizing code quality, scalability, and best practices.

---

## 🚀 Current Features
- Browse movies from a public movie API
- Display movie list with title, rating, poster, and release date
- Navigation-based flow using `NavigationStack`
- Async data fetching using `async/await`
- Basic loading and error handling
- SwiftUI-first UI approach

---

## 🏗 Architecture
The app follows a **clean and scalable MVVM architecture**, designed for maintainability and testability as the project grows.

**Key principles:**
- MVVM (Model–View–ViewModel)
- Clear separation of concerns:
  - Presentation (Views & ViewModels)
  - Domain (Models)
  - Networking (API layer)
- Protocol-oriented design
- Dependency Injection to decouple components
- Prepared structure for future testing and scalability

---

## 🧰 Tech Stack
- **Language:** Swift 5.9
- **UI Framework:** SwiftUI
- **Concurrency:** Async/Await
- **Reactive:** Combine (planned where appropriate)
- **Networking:** URLSession
- **Architecture:** MVVM
- **Testing:** XCTest (planned with mocked network layer)

---

## 🌐 API
Movie data is fetched from a public movie API such as **The Movie Database (TMDB)**.

🔒 API keys are **not included** in the repository for security reasons.

---

## 🛠 Setup
To run the project locally:

1. Clone the repository
2. Create a `Secrets.xcconfig` file
3. Add your API key
4. Build and run the project using Xcode

---

## 🧪 Testing
Planned unit tests for:
- ViewModels
- Business logic
- Networking layer using mocked services

The testing strategy is focused on predictability and isolation.

---

## 📱 Requirements
- iOS 17+
- Xcode 15+
- Swift 5.9+

---

## 🧠 Motivation
This project was created as a **portfolio application** to demonstrate:
- Real API consumption
- Modern iOS concurrency
- Clean and scalable architecture
- Best practices in SwiftUI development
- Focus on maintainable and readable code

---

## 🔧 Future Improvements
- Search functionality
- Pagination
- Local persistence (favorites / caching)
- UI refinements and animations
- Expanded test coverage

---

## 👨‍💻 Author
**Adrián Correa Ramos**  
iOS / Mobile Software Engineer  
GitHub: https://github.com/AdrianCR08


