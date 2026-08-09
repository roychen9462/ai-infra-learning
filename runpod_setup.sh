#!/bin/bash
set -e

echo "=== Starting RunPod dev environment ==="

# --------------------------------------------------
# Persistent cache
# --------------------------------------------------
mkdir -p /workspace/hf-cache

export HF_HOME=/workspace/hf-cache
export HF_HUB_CACHE=/workspace/hf-cache/hub

# --------------------------------------------------
# Runtime caches
# Keep these on the 150GB runtime disk
# --------------------------------------------------
export UV_CACHE_DIR=/root/.cache/uv
export PIP_CACHE_DIR=/root/.cache/pip
export TRITON_CACHE_DIR=/root/.cache/triton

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

# --------------------------------------------------
# Workspace
# --------------------------------------------------
mkdir -p /workspace/repos

echo ""
echo "=== Environment ==="
echo "HF_HOME=$HF_HOME"
echo "UV_CACHE_DIR=$UV_CACHE_DIR"

echo ""
nvidia-smi

echo ""
python --version
uv --version

echo ""
echo "=== RunPod dev environment ready ==="
