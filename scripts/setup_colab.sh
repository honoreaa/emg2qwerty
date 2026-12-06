#!/usr/bin/env bash

set -euo pipefail
pip install -q hydra-core==1.3.2  omegaconf==2.3.0 hydra-submitit-launcher==1.2.0 pytorch-lightning==1.8.6 torchmetrics==0.11.4 lightning-bolts==0.7.0 h5py pandas scipy click unidecode python-Levenshtein pyyaml

pip install -q -e . --no-deps

echo "setup done. now we run export TORCH_FORCE_NO_WEIGHTS_ONLY_LOAD=1"