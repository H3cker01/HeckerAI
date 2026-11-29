#!/bin/bash
set -e

echo "=== HeckerAI Codespaces Setup ==="

# 1. Install Python deps
echo "[1/4] Installing Python dependencies..."
pip install -q fastapi httpx uvicorn requests pydantic

# 2. Install Ollama
echo "[2/4] Installing Ollama..."
curl -fsSL https://ollama.com/install.sh | sh

# 3. Start Ollama in background
echo "[3/4] Starting Ollama server..."
ollama serve &
sleep 5

# 4. Pull models only if not already present
echo "[4/4] Checking models..."

if ollama list | grep -q "qwen2.5-coder:7b"; then
    echo "  qwen2.5-coder:7b already present, skipping pull."
else
    echo "  Pulling qwen2.5-coder:7b (4.7GB — this will take a while)..."
    ollama pull qwen2.5-coder:7b
fi

if ollama list | grep -q "huihui_ai/qwen2.5-coder-abliterate:7b"; then
    echo "  huihui_ai/qwen2.5-coder-abliterate:7b already present, skipping pull."
else
    echo "  Pulling huihui_ai/qwen2.5-coder-abliterate:7b (4.7GB)..."
    ollama pull huihui_ai/qwen2.5-coder-abliterate:7b
fi

# 5. Rebake HeckerAI models with system prompt
echo "[5/5] Baking heckerai models..."
ollama rm heckerai 2>/dev/null || true
ollama create heckerai -f Modelfile
echo "  heckerai baked."

ollama rm heckerai-abliterate 2>/dev/null || true
ollama create heckerai-abliterate -f Modelfile.abliterate
echo "  heckerai-abliterate baked."

echo ""
echo "=== Done! Run: ./launch.sh ==="
