# JARVIS X
Evolution of jarvis_ai_web: the API key now lives on the server, and the assistant gets a verified agent loop.

## Run
**Windows:** double-click `run.bat` (first run creates `.env`; paste your Groq key into it, save, run again).

**Manual:** copy `.env.example` to `.env`, put your key in it, then:
```
pip install -r requirements.txt
cd backend && uvicorn main:app --reload      # open http://localhost:8000
python -m pytest tests -q                    # run from project root
```
No cloud key? Install Ollama from ollama.com, run `ollama pull llama3.2`, and JARVIS X uses it automatically. Providers tried in order: Groq, Gemini, Ollama. The header shows which model is live.
**Revoke the key that was in your old script.js and any git history — it was public.**

## What's new
| Piece | File | Mechanism |
|---|---|---|
| Model router | core.py `llm` | Groq, falls back to local Ollama |
| Task engine | `do_task` | plan → permission gate → execute → verify → recover |
| Verification | tools' `verified` | Post-condition checks (e.g. read-back hash), never the model's claim |
| Permissions | `TOOLS` tiers | read = auto, write = explicit Approve; paths confined to `workspace/` |
| Consent memory | `remember/confirm` | confirmed vs assumed facts; user can confirm/forget |
| Audit | `log/audit_ok` | SHA-256 hash chain; edits to history are detected |
