#!/bin/bash
# Script to run Command A Plus GGUF model on Tesla P40 using llama.cpp (BeeLLama backend)
# Set the GPU to use (Tesla P40 is CUDA1, so we set visible devices to 1)
export CUDA_VISIBLE_DEVICES=1

# Default values
MODEL_PATH="${1:-}"
NGL="${2:-999}"
CTX="${3:-4096}"
BATCH="${4:-512}"
THREADS="${5:-6}"

if [ -z "$MODEL_PATH" ]; then
  echo "Usage: $0 <model_path> [ngl] [ctx] [batch] [threads]"
  echo "  model_path: Path to the GGUF model file"
  echo "  ngl: Number of layers to offload to GPU (default: 999, meaning offload all)"
  echo "  ctx: Context size (default: 4096)"
  echo "  batch: Batch size (default: 512)"
  echo "  threads: Number of CPU threads (default: 6)"
  exit 1
fi

if [ ! -f "$MODEL_PATH" ]; then
  echo "Error: Model file not found at $MODEL_PATH"
  exit 1
fi

# Run the model
llama-cli -m "$MODEL_PATH" -ngl "$NGL" -c "$CTX" -b "$BATCH" -t "$THREADS"