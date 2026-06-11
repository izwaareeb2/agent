# DealPilot ADK Agent

Google ADK agent with MongoDB MCP for the Business Proposal Agent project.

## Structure

```
dealpilot/       # ADK agent (app name: dealpilot)
mcp_server.py    # MongoDB MCP tools
Dockerfile       # Cloud Run deploy
```

## Local run

```powershell
python -m venv .venv
.\.venv\Scripts\pip install -r requirements.txt
copy dealpilot\.env.example dealpilot\.env
# Edit dealpilot\.env with your keys
.\.venv\Scripts\adk.exe web --port 8080
```

Open http://127.0.0.1:8080 and select **dealpilot**.

## Cloud Run deploy

1. Connect this repo to Cloud Run
2. Build type: **Docker**
3. Dockerfile: `Dockerfile` (root)
4. Port: `8080`
5. Memory: **1 GiB** (recommended for MCP + Gemini)
6. Startup timeout: **300s** (if MCP cold start is slow)

Uses `uvicorn main:app --host 0.0.0.0` (required for Cloud Run — `adk web` alone binds to localhost).

**Environment variables:**

| Variable | Description |
|----------|-------------|
| `GOOGLE_API_KEY` | Gemini API key |
| `GOOGLE_GENAI_USE_VERTEXAI` | `FALSE` for AI Studio |
| `MDB_MCP_CONNECTION_STRING` | MongoDB Atlas URI |
| `MONGODB_DATABASE` | `proposaldb` |
| `GEMINI_MODEL` | `gemini-2.5-flash` |
| `ALLOWED_ORIGINS` | `*` or your Vercel URL |

## Frontend connection

Set in Vercel:

```
ADK_AGENT_URL=https://your-agent-xxxxx.run.app
ADK_APP_NAME=dealpilot
USE_ADK_AGENT=true
```
