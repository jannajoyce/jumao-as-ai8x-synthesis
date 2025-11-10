# #!/bin/sh
DEVICE="MAX78000"
GEN_PATH="C:\MaximSDK\Examples\MAX78000\CNN"
COMMON_ARGS="--device $DEVICE --timer 0 --display-checkpoint --verbose"

QUANTIZED_MODEL="/c/Users/DWIGHT LANCE JUMAOAS/ai8x_thesis/ai8x-training/logs/2025.10.08-233826/qat_best-quantized.pth.tar"
YAML="/c/Users/DWIGHT LANCE JUMAOAS/ai8x_thesis/ai8x-synthesis/networks/cats-dogs-hwc.yaml"
SAMPLE="/c/Users/DWIGHT LANCE JUMAOAS/ai8x_thesis/ai8x-training/logs/2025.10.08-233826/sample_cats_vs_dogs.npy"

python ai8xize.py --test-dir "$GEN_PATH" --prefix cats-dogs_gen --overwrite --checkpoint-file "$QUANTIZED_MODEL" --config-file "$YAML" --fifo --softmax $COMMON_ARGS "$@"
