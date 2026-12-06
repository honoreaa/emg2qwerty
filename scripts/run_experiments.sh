#!/usr/bin/env bash
set -euo pipefail
export TORCH_FORCE_NO_WEIGHTS_ONLY_LOAD=1
cd "$(dirname "$0")/.."
python scripts/make_proximity_configs.py
for n in near4 far4 near2 far2 near8 far8; do
  [ -f "$OUT/$n/.done" ] && continue
  mkdir -p "$OUT/$n"
  python -m emg2qwerty.train user=single_user_$n dataset.root=$DATA_ROOT \
    trainer.accelerator=gpu trainer.devices=1 trainer.max_epochs=${EPOCHS:-40} \
    num_workers=2 ${EXTRA:-} hydra.run.dir=$OUT/$n 2>&1 | tee $OUT/$n/run.log
  touch $OUT/$n/.done
done
