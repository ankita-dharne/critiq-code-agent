# Code Critiq Agent

[![Python 3.12+](https://img.shields.io/badge/Python-3.12+-blue.svg)](https://www.python.org/)
[![Google Vertex AI](https://img.shields.io/badge/Google%20Cloud-Vertex%20AI-4285F4.svg)](https://cloud.google.com/vertex-ai)
[![Gemini 2.5 Flash](https://img.shields.io/badge/LLM-Gemini%202.5%20Flash-8E75B2.svg)](https://deepmind.google/technologies/gemini/)
[![Google Cloud Run](https://img.shields.io/badge/Deployed%20on-Cloud%20Run-success.svg)](https://cloud.google.com/run)

A robust, multi-agent AI workflow built with the **Google Agent Development Kit (ADK)** that serves as an automated Senior Developer Mentor. It analyzes code snippets for code smells, readability, and performance issues, then synthesizes the findings into empathetic, actionable feedback.

This project demonstrates advanced LLM orchestration, state management, and cloud-native deployment practices—ideal for modern AI-assisted software engineering.

## 🚀 Architecture & Key Features

This project uses a unified **Agent** workflow powered by **Gemini 2.5 Flash** on **Google Vertex AI** to deliver a seamless chat experience:

*   **Unified Mentor Agent (`critiq_workflow`)**: Operates as both a strict technical auditor and an empathetic mentor. It leverages custom ADK state tools to maintain conversational context while identifying anti-patterns, performance bottlenecks, and code smells, synthesizing the findings into an encouraging, readable developer experience in a single cohesive response.

## 🛠️ Tech Stack

- **Language**: Python 3.12+
- **AI & Frameworks**: Google Agent Development Kit (ADK), Gemini 2.5 Flash
- **Cloud Infrastructure**: Google Cloud Platform (Vertex AI, Cloud Run)
- **DevOps**: `uv` (fast dependency management), Shell Scripting

## 📋 Prerequisites

- Python 3.12+
- A Google Cloud Project with the Vertex AI API enabled.
- uv (for running the local ADK server isolated environments).

## 💻 Local Setup

1. Clone the repository.
2. Create a `.env` file in the root directory and configure your Google Cloud project settings:

```env
# .env
GOOGLE_CLOUD_PROJECT="your-google-cloud-project-id"
GOOGLE_CLOUD_LOCATION="us-central1"
MODEL="gemini-2.5-flash"

# Optional: If using a downloaded Service Account JSON key for local auth
# SERVICE_ACCOUNT="/path/to/your/service-account.json"
```

3. Ensure you are authenticated with Google Cloud. If you aren't using a Service Account JSON file, authenticate your local terminal:
```bash
gcloud auth application-default login
```

## 🏃‍♂️ Running Locally

Start the local ADK API server:
```bash
./run_local_server.sh
```
*The server will boot up and expose endpoints at `http://localhost:8000`.*

In a separate terminal, run the local test script to send a code snippet to the agent:
```bash
./test_local.sh
```

## ☁️ Deploying to Google Cloud Run

You can easily deploy this multi-agent workflow to a live endpoint using Google Cloud Run.

1. Deploy from source:
```bash
gcloud run deploy critiq-code \
  --source . \
  --region us-central1 \
  --allow-unauthenticated \
  --set-env-vars=GOOGLE_CLOUD_PROJECT="your-google-cloud-project-id",GOOGLE_CLOUD_LOCATION="us-central1"
```

2. Once deployed, test the live API:
```bash
./test_agent.sh
```

## 🔧 Customizing the Agents

You can modify the agent instructions, the LLM model used, and add new custom tools (like GitHub integrations or unit test generators) in `agent.py`. The ADK engine will automatically dynamically route your changes upon the next server start.