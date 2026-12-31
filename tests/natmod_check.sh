#!/bin/bash
# gifio's tests against a native .mpy on a stock Unix port: the round trips,
# then Pillow on every frame both ways. MICROPYTHON is the port and NATMOD_RUN
# the folder holding gifio.mpy; the release workflow sets both.
set -euo pipefail
cp tests/test_gifio.py "$NATMOD_RUN/"
mkdir -p "$NATMOD_RUN/out"
(cd "$NATMOD_RUN" && "$MICROPYTHON" -X heapsize=8M test_gifio.py --out out)
cp "$NATMOD_RUN/gifio.mpy" "$NATMOD_RUN/out/"
python3 tests/check_gifio_pillow.py "$MICROPYTHON" "$NATMOD_RUN/out"
