# AGENTS.md

- Tests need a MicroPython with gifio in it, built from v1.29.0 with `USER_C_MODULES=<this folder>` ([README](README.md#build-it-into-firmware)). Run `tests/test_gifio.py --out DIR` with `-X heapsize=8M`, then `python3 tests/check_gifio_pillow.py <micropython> DIR` (needs numpy and Pillow).
- `tests/fuzz_decoder.c` builds with gcc and the address sanitizer, no MicroPython: the command is in `.github/workflows/ci.yml`.
- A folder named `gifio` in the current directory imports as an empty package, so run tests from somewhere that has none.
- `src/mod_gifio.c` is both the firmware binding and the native module's: keep the module tables that only firmware uses under `#if !MICROPY_ENABLE_DYNRUNTIME`, and see the [kit's traps](https://github.com/PyDevices/micropython-natmod) before adding statics.
- `third_party/animatedgif/` is renamed in its header so it can link beside LVGL's copy; list any change in its `ORIGIN.txt`.
- The native build needs `MPY_DIR`, pyelftools and `ar`; `NATMOD_KIT_REF` in `natmod/Makefile` pins the kit.
- `MICROPYTHON_ONLY` tells OmniPython's CircuitPython builds to leave gifio out: CircuitPython has its own.
- On a board, a frozen `gifio` wins over `/lib` on MicroPython.
- Releases are tagged `vX.Y.Z` and each new one is marked latest.
- Examples follow one style. Start a file under `examples/` with the three REUSE licence lines, then a docstring: a one-line imperative summary, a short paragraph on what it shows, then `Needs:`, `Run it:` and `Tested on:` in that order, naming only where it ran. Put settings under `# Change these to match your setup.` and a full-sentence comment above each step. Leave out issue numbers, bench port names and session history. A style-only rewrite never changes behaviour.
