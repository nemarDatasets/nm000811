#!/usr/bin/env bash
# Re-run the BIDS conversion of osf_d5yrf from the external OSF directory (converter commit 7c18783a3b).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at the external OSF directory instead of the campaign path
# (OSF_PROJECT_ROOT). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
SOURCE=${NERD_SOURCE:?Set NERD_SOURCE to the external OSF project directory}
SOURCE=$(cd "$SOURCE" && pwd)
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id osf_d5yrf --source "$SOURCE" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/osf_d5yrf.json" --commit 7c18783a3b
