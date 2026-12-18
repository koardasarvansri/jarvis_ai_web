# 🚀 JARVIS X – Adaptive AI Personal Assistant

**JARVIS X** is an advanced AI-powered personal assistant designed to evolve beyond traditional chatbot systems. It combines conversational AI, multi-provider model routing, task planning, controlled tool execution, persistent memory, independent task verification and tamper-evident activity logging.

The project introduces a verified agent workflow that follows:

**Understand → Plan → Approve → Execute → Verify → Recover**

The long-term vision is to develop JARVIS X into a multimodal, adaptive and intelligent personal AI operating environment.

---

## 🌟 Key Features

### 1. Multi-Provider AI Model Router
- Supports Groq API.
- Supports Google Gemini API.
- Supports locally hosted Ollama models.
- Automatically discovers available models.
- Selects suitable chat models.
- Automatically falls back to another available provider when a provider fails.
- Displays the currently available AI provider and model.

### 2. Verified Autonomous Task Execution
- Converts user instructions into structured task plans.
- Breaks complex requests into smaller executable steps.
- Selects tools according to the task requirements.
- Executes permitted operations.
- Independently verifies execution results.
- Attempts recovery when an operation fails.
- Reports verified outcomes instead of blindly trusting AI-generated success messages.

### 3. Consent-Based Persistent Memory
- Stores user-provided information.
- Separates confirmed facts from assumed information.
- Allows users to confirm previously assumed facts.
- Supports deleting individual memories.
- Uses stored confirmed information as conversational context.

### 4. Permission-Based Tool Execution
JARVIS X currently supports the following tools:

| Tool | Function |
|---|---|
| Calculator | Safely evaluates mathematical expressions |
| File Listing | Lists files inside the workspace |
| File Reader | Reads workspace files |
| File Writer | Creates or updates workspace files |

Read operations are automatically permitted, while file-writing operations require explicit user approval.

Workspace path restrictions prevent file operations from escaping the configured workspace.

### 5. Independent Verification Engine
- Performs post-execution checks.
- Verifies written file contents using SHA-256 hashes.
- Identifies unsuccessful operations.
- Supports retry and recovery mechanisms.
- Distinguishes verified, unverified, failed and approval-pending tasks.

### 6. Tamper-Evident Audit Logging
- Records important assistant activities.
- Uses SHA-256 hash chaining.
- Maintains previous-entry hash references.
- Checks the integrity of stored audit history.
- Detects modifications to previously recorded entries.

### 7. Voice Interaction
- Browser-based speech recognition.
- Text-to-speech responses.
- Voice-based command input.
- Chrome and Edge speech recognition support where available.

### 8. Futuristic User Interface
- Interactive AI dashboard.
- Real-time model status.
- Conversation interface.
- Task execution controls.
- Memory management panel.
- Activity and audit history.
- Animated Three.js background.
- Responsive visual layout.

---

## 🧠 System Architecture

```text
                 JARVIS X
                     |
              User Interface
                     |
             FastAPI Backend
                     |
              AI Model Router
                     |
          Groq / Gemini / Ollama
                     |
             Intent Processing
                     |
              Task Planner
                     |
          Permission Management
                     |
              Tool Execution
                     |
          Independent Verification
                     |
              Recovery Engine
                     |
          Persistent Memory
                     |
              Audit Logging
                     |
                SQLite
```

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| HTML5 | Frontend structure |
| CSS3 | Interface design and animations |
| JavaScript | Frontend functionality |
| Python | Core AI logic |
| FastAPI | Backend API framework |
| SQLite | Persistent memory and audit storage |
| HTTPX | AI provider communication |
| Groq API | Cloud AI inference |
| Gemini API | Alternative AI inference |
| Ollama | Local AI model execution |
| Three.js | Interactive 3D background |
| Pytest | Automated testing |
| SHA-256 | Audit integrity and file verification |

---

## 📂 Project Structure

```text
JARVIS-X/
│
├── backend/
│   ├── core.py
│   └── main.py
│
├── frontend/
│   ├── index.html
│   ├── style.css
│   └── script.js
│
├── tests/
│   └── test_core.py
│
├── .env.example
├── .gitignore
├── requirements.txt
├── run.bat
└── README.md
```

---

## ⚙️ Installation and Setup

### Prerequisites

- Python 3.10 or later
- Internet connection for cloud AI providers
- Groq API key or Gemini API key, or a locally running Ollama installation
- Git (optional)

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

Navigate into the project:

```bash
cd jarvis_x
```

### Step 2: Create a Virtual Environment

```bash
python -m venv venv
```

Activate it on Windows:

```bash
venv\Scripts\activate
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Configure Environment Variables

Copy `.env.example` and create a file named `.env`.

Add your API key:

```env
GROQ_API_KEY=your_groq_api_key
```

Alternatively, configure Gemini:

```env
GEMINI_API_KEY=your_gemini_api_key
```

For local Ollama execution, install Ollama and download a model:

```bash
ollama pull llama3.2
```

### Step 5: Start the Application

From the project root:

```bash
cd backend
uvicorn main:app --reload
```

Open your browser:

```text
http://localhost:8000
```

### Step 6: Run Automated Tests

From the project root:

```bash
python -m pytest tests -q
```

---

## 🧪 Current Testing Coverage

The project includes automated tests for:

- File-writing approval requirements.
- Workspace path traversal protection.
- Task recovery after execution failures.
- Safe mathematical expression evaluation.
- Audit-chain tampering detection.
- Confirmed and assumed memory handling.
- AI model selection.
- Model discovery and provider error handling.

---

## 🔬 Future Development Roadmap

The following capabilities are planned extensions and are not yet implemented in the current version.

| Module | Planned capabilities |
|---|---|
| Multimodal Intelligence | Image, audio, video and document understanding |
| Advanced Memory | Knowledge graphs and contextual memory retrieval |
| Multi-Agent System | Collaborative research, coding and planning agents |
| Computer Automation | Desktop and browser interaction |
| Research Intelligence | Academic research and source verification |
| Developer Assistant | Code generation, debugging and automated testing |
| Productivity Intelligence | Email, calendar and workflow automation |
| Adaptive Learning | User-approved preference learning and skill improvement |
| Advanced Security | Authentication, access control and detailed security monitoring |
| Self-Evaluation | Task performance analysis and continuous benchmarking |

---

## 🔐 Security Considerations

- Keep API keys inside `.env`.
- Never upload `.env` to GitHub.
- Use explicit approval for operations that modify files.
- Restrict file access to the configured workspace.
- Maintain activity records.
- Run the application locally unless proper authentication and deployment security have been implemented.

The current audit mechanism is tamper-evident, not an immutable or externally secured audit service.

---

## 🎯 Project Vision

JARVIS X aims to evolve into an intelligent personal AI operating environment capable of understanding user intent, remembering relevant context, coordinating specialized agents, executing authorized tasks, verifying outcomes and recovering from failures.

The research direction focuses on building a more reliable, adaptive and accountable AI assistant rather than simply generating conversational responses.

**The ultimate objective is to move from an AI that only answers questions to an AI system that can responsibly complete and verify meaningful tasks.**

---

## 👨‍💻 Project Status

**Current Stage:** Initial working prototype

**Development Approach:** Modular and extensible architecture

**Future Goal:** Advanced multimodal and autonomous AI operating environment

**Note:** The future-development features are planned research and engineering directions, not claims of existing functionality or worldwide originality.

---

⭐ If you find this project interesting, consider starring the repository and following its development.
