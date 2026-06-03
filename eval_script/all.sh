#!/bin/bash
set -e

MODEL_NAME="${1:-$MODEL_NAME}"
if [[ -z "$MODEL_NAME" ]]; then
  echo "Usage: bash run_all.sh <MODEL_NAME>"
  exit 1
fi

export MODEL_NAME

bash /workspace/ComfyUI/models/instantid/Gen-DPO/eval_script/arc.sh
bash /workspace/ComfyUI/models/instantid/Gen-DPO/eval_script/mmlu.sh
bash /workspace/ComfyUI/models/instantid/Gen-DPO/eval_script/qa.sh
bash /workspace/ComfyUI/models/instantid/Gen-DPO/eval_script/wino.sh
bash /workspace/ComfyUI/models/instantid/Gen-DPO/eval_script/hellaswag.sh
bash /workspace/ComfyUI/models/instantid/Gen-DPO/eval_script/gsm8k.sh
