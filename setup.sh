#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "=================================================="
echo " MTA_AI_Workshop - Otomatik Kurulum (macOS/Linux)"
echo "=================================================="
echo

if ! command -v uv >/dev/null 2>&1; then
    echo "[1/2] uv bulunamadi, kuruluyor..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
else
    echo "[1/2] uv zaten kurulu."
fi

if ! command -v uv >/dev/null 2>&1; then
    echo
    echo "[HATA] uv PATH icinde bulunamadi. Terminali kapatip acarak tekrar deneyin."
    exit 1
fi

echo
echo "[2/2] Python ortami ve kutuphaneler kuruluyor (uv sync)..."
uv sync

echo
echo "=================================================="
echo " Kurulum basariyla tamamlandi!"
echo " JupyterLab'i baslatmak icin: uv run jupyter lab"
echo "=================================================="
