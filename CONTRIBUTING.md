# Contributing to cyrius-doom

## Important

This is a **clean-room implementation**. Do NOT reference or copy from the id Software DOOM source code.
Use only documented specs (Unofficial DOOM Specs, DOOM Wiki, DOOM Black Book).

## Development

1. Install the Cyrius toolchain pinned in `cyrius.cyml`
2. `sh scripts/get-wad.sh wad` to download DOOM1.WAD (shareware — freely distributable)
3. `cyrius deps && cyrius build src/main.cyr build/doom` to compile
4. `./build/doom wad/DOOM1.WAD` to run
5. `cyrius test tests/doom.tcyr` to test (every `tests/*.tcyr` runs in CI)

## License

GPL-3.0-only. By contributing, you agree to this license.
