#!/bin/bash
# Detect if running in GitHub Codespaces
if [ -n "$CODESPACE_NAME" ]; then
    echo "Running in Codespaces — binding to 0.0.0.0:8000"
    ollama serve &
    sleep 3
    uvicorn app:app --host 0.0.0.0 --port 8000
else
    echo "Running locally — binding to 127.0.0.1:8000"
    systemctl start ollama
    uvicorn app:app --host 127.0.0.1 --port 8000
fi
