#!/bin/sh

# Use forward slashes and no r"..." prefix
LOG_DIRECTORY="/c/Users/DWIGHT LANCE JUMAOAS/ai8x_thesis/ai8x-training/logs/2025.10.08-233826"

# Run the quantization script
python quantize.py "$LOG_DIRECTORY/best.pth.tar" "$LOG_DIRECTORY/qat_best-quantized.pth.tar" --device MAX78000 -v "$@"
