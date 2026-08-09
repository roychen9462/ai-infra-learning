#!/bin/bash
set -e

echo "=== Starting RunPod dev environment ==="

# RunPod already configures persistent caches under /workspace/.cache.
# Keep those defaults instead of overriding them here.

# --------------------------------------------------
# Hugging Face authentication
# HF_TOKEN should be configured as a RunPod secret/env
# --------------------------------------------------
if [ -n "$HF_TOKEN" ]; then
    echo "HF_TOKEN detected."
else
    echo "WARNING: HF_TOKEN is not set."
fi

# --------------------------------------------------
# Install basic development tools
# --------------------------------------------------
apt-get update

apt-get install -y \
    git \
    git-lfs \
    curl \
    wget \
    vim \
    tmux \
    build-essential \
    ninja-build \
    cmake

git lfs install

# --------------------------------------------------
# Install uv if necessary
# --------------------------------------------------
if ! command -v uv >/dev/null 2>&1; then
    echo "Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
fi

export PATH="$HOME/.local/bin:$PATH"

# Install codex
if ! command -v codex >/dev/null 2>&1; then
    echo "Installing Codex CLI..."
    curl -fsSL https://chatgpt.com/codex/install.sh | sh
fi

# Install muse code
if ! command -v muse >/dev/null 2>&1; then
    echo "Installing Muse Code..."
    curl -fsSL https://dev.meta.ai/install.sh | bash
fi

# --------------------------------------------------
# Workspace
# --------------------------------------------------
mkdir -p /workspace/repos

echo ""
echo "=== Environment ==="
echo "Cache configuration is provided by RunPod under /workspace/.cache"

echo ""
nvidia-smi

echo ""
python --version
uv --version
codex --version || true
muse --version || true

echo ""
echo "=== RunPod dev environment ready ==="
