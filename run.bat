@echo off
cd /d "%~dp0"
if not exist .env (
  copy .env.example .env >nul
  echo A .env file was created. Open it, replace your_key_here with your Groq key, save, then run this file again.
  notepad .env
  pause & exit /b
)
if not exist venv python -m venv venv
call venv\Scripts\activate
pip install -q -r requirements.txt
cd backend
start "" http://localhost:8000
uvicorn main:app --reload
