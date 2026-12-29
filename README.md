<br/>
<div align="center">
  <img src="frontend/assets/icons/icon.png" alt="Clarity AI Logo" width="100">
  <h1 align="center">Clarity AI</h1>
  <p align="center">
    Your Personal Multi-Agent AI Companion for Holistic Self-Improvement.
    <br />
    <a href="#-key-features"><strong>Explore the features »</strong></a>
    <br />
    <br />
  </p>
</div>

<!-- Badges -->
<div align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter" alt="Flutter">
  <img src="https://img.shields.io/badge/Python-3.9+-blue?logo=python" alt="Python">
  <img src="https://img.shields.io/badge/Backend-FastAPI-green?logo=fastapi" alt="FastAPI">
  <img src="https://img.shields.io/badge/Database-Supabase-green?logo=supabase" alt="Supabase">
  <img src="https://img.shields.io/badge/AI-Groq-purple" alt="Groq">
  <img src="https://img.shields.io/badge/Deployment-Fly.io-violet?logo=fly" alt="Fly.io">
  <img src="https://img.shields.io/badge/License-MIT-lightgrey" alt="License">
</div>

---

**Clarity AI** is a next-generation personal wellness application designed to provide holistic guidance and insights across all facets of life. It moves beyond single-purpose chatbots by integrating a suite of specialized AI coaches; from a personal trainer to a financial advisor; into a single, cohesive platform. Through reflective journaling, real-time feedback, and comprehensive progress tracking, Clarity AI empowers users to understand themselves better and take actionable steps towards their goals.

This is an active full-stack project built with Flutter and FastAPI, with a Docker-based deployment configuration for Fly.io.

<br/>

## ✨ Key Features

*   **Multi-Agent AI Coaching:** Interact with a team of specialized AI experts, each with a unique persona and knowledge domain, including:
    *   Personal Trainer & Nutritionist
    *   Mental Health Coach
    *   Financial Advisor
    *   Career Coach
    *   ...and more.

*   **Reflective Journaling with Real-Time Feedback:** Write journal entries and receive instant, insightful, and encouraging comments from your team of AI coaches, delivered via a live WebSocket connection.

*   **Advanced Scalable AI Memory:** A custom-built "Cumulative Summary + Active Window" memory system allows AI agents to maintain long-term context on your journey, providing deeply personalized and relevant advice without exceeding context limits.

*   **Comprehensive Health & Wellness Dashboard:** Track your daily progress at a glance with an integrated dashboard for:
    *   Water Intake
    *   Nutritional Analysis (Calories, Macros, Micros)
    *   Weight Logging with Historical Charts

*   **Gamification & Engagement System:** Stay motivated by earning XP for completing tasks like journaling and logging meals. Level up and track your progress through a rewarding gamification layer.

*   **Secure Authentication & User Data Isolation:** A complete, secure authentication system (Login, Signup, Session Management) built on Supabase, with database Row Level Security (RLS) intended to help isolate users' data.

<!--
## 📸 Screenshots

*(This section would feature high-quality screenshots of the application)*

| Dashboard                                | Journal with AI Comments                  | Agent Chat                               |
| ---------------------------------------- | ----------------------------------------- | ---------------------------------------- |
| *(Image of the main HomeScreen)*        | *(Image of the JournalScreen)*            | *(Image of the AgentChatScreen)*         |
| A holistic view of your daily progress.  | Receive instant feedback on your thoughts. | Get personalized advice from an expert.  |
-->

## 🛠️ Technical Architecture

This project is architected as a modern, decoupled full-stack application, with a clear separation of concerns between the frontend, backend, and database services.

| Component         | Technology                                                                          | Description                                                                                             |
| ----------------- | ----------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| **Mobile App**    | [Flutter](https://flutter.dev/)                                                     | A cross-platform UI toolkit for building the native iOS and Android application from a single codebase. |
| **State Mgmt**    | [Provider](https://pub.dev/packages/provider)                                       | For clean, scalable, and reactive state management across the Flutter application.                      |
| **Backend API**   | [FastAPI](https://fastapi.tiangolo.com/) (Python)                                   | A high-performance, asynchronous web framework for building the RESTful API and WebSocket services.   |
| **AI Provider**   | [Groq](https://groq.com/)                                                            | Provides chat completions for the AI coaches through the backend AI service.                                  |
| **Database**      | [Supabase](https://supabase.com/) (PostgreSQL)                                      | The backend-as-a-service provider for the Postgres database, user authentication, and RLS.              |
| **Real-time**     | WebSockets                                                                          | Enables instant, bi-directional communication for pushing live AI journal comments to the client.       |
| **Deployment**    | [Docker](https://www.docker.com/), [Fly.io](https://fly.io/)                         | The backend includes a Dockerfile and Fly.io configuration for deployment.     |

## 🚀 Getting Started

Follow these instructions to get a local copy of the project up and running for development and testing purposes.

### Prerequisites

Ensure you have the following tools installed on your machine:
*   [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart 3.8.1 or later, as specified in `frontend/pubspec.yaml`.
*   [Python](https://www.python.org/downloads/) (version 3.9 or higher)
*   A Supabase project and Groq API key for development.
*   [Docker Desktop](https://www.docker.com/products/docker-desktop/) and [Fly.io CLI (`flyctl`)](https://fly.io/docs/hands-on/install-flyctl/) are only needed for container/deployment workflows.

### 1. Backend Setup

The backend server must be running for the frontend to communicate with.

```bash
# 1. Clone the repository
git clone https://github.com/DaysonRegulus/AI-Advisor.git
cd AI-Advisor/backend

# 2. Create and activate a Python virtual environment
python -m venv venv
source venv/bin/activate  # Windows PowerShell: .\venv\Scripts\Activate.ps1

# 3. Install dependencies
pip install -r requirements.txt

# 4. Set up your environment secrets
# Create a .env file by copying the template
cp .env.example .env  # Windows PowerShell: Copy-Item .env.example .env

# Open backend/.env and set SUPABASE_URL, SUPABASE_SERVICE_KEY,
# SUPABASE_KEY and GROQ_API_KEY using your own development credentials.

# 5. Run the development server
uvicorn main:app --reload --host 0.0.0.0
```
Keep the Supabase service-role key and AI provider keys in the backend only. Do not commit `.env`, paste credentials into Flutter config, or enable debug prompt logging with real personal journal data. The chat service currently uses `GROQ_API_KEY` (its Python module retains the older `gemini_service.py` name). The example also lists `GEMINI_API_KEY`, but the current chat implementation uses Groq.

> **Note:** Open `http://127.0.0.1:8000/` to check for a JSON response with `"status": "ok"`, and `http://127.0.0.1:8000/docs` to view the interactive API docs. The root check confirms startup, not that authentication or AI requests succeed.

### 2. Frontend Setup

With the backend running, you can now launch the Flutter application.

```bash
# 1. Navigate to the frontend directory
cd ../frontend

# 2. Set up your environment configuration
# Copy the tracked template to the ignored local config file:
cp lib/config.dart.example lib/config.dart  # Windows: Copy-Item lib/config.dart.example lib/config.dart

# 3. Keep the default baseUrl for the Android emulator (10.0.2.2:8000).
# For an iOS simulator or Windows desktop use localhost:8000;
# for a physical phone use your development computer's reachable LAN IP.

# 4. Get all Flutter dependencies
flutter pub get

# 5. Run the application on your connected device or emulator
flutter run
```

## ☁️ Deployment

The backend is configured for production deployment on [Fly.io](https://fly.io/) using Docker.

1.  **Containerize the App:** From `backend/`, the included `Dockerfile` installs requirements and starts Uvicorn on port 8000.
2.  **Set Secrets:** Set credentials using Fly.io secrets rather than including them in the image or repository.
    ```bash
    fly secrets set SUPABASE_URL="..." SUPABASE_SERVICE_KEY="..." SUPABASE_KEY="..." GROQ_API_KEY="..."
    ```
3.  **Deploy:** A single command builds the image, pushes it to the registry, and deploys it globally.
    ```bash
    fly deploy
    ```

## 🗺️ Roadmap

This project is an active work-in-progress. Future enhancements include:

*   [x] Core multi-agent chat functionality.
*   [x] "Master Overseer" daily summaries.
*   [x] Interactive Journaling with AI commentary.
*   [x] XP & Leveling system.
*   [x] Scalable AI Memory architecture.
*   [x] **Trackers:** Implement trackers for Weight, Water, Fitness, and Habits.
*   [x] **User Authentication:** Full sign-up, login, and profile management flow.
*   [x] **Deployment configuration:** Docker and Fly.io.
*   [ ] **Skill Tree:** Design and build a deep, gamified skill tree for personal development.
*   [ ] **UI/UX Polish:** Further refine the user interface and experience.

## 📄 License

This project is distributed under the MIT License. See `LICENSE` for more information.