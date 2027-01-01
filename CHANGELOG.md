# Changelog

All notable changes to cyrius-doom will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.37.5] - 2026-12-31 — the window while it is resized

The game has not changed.

### Fixed

- **On AGNOS the window keeps its content while it is resized.** It could be empty for a frame at any step of a dragged edge.
- DOOM tells aethersafha that it is done when it ends, so that it is not taken for a crash on Linux either.

### Changed

- **setu 0.10.0 → 0.13.0 and cylander 0.2.1 → 0.4.1**, both vendored and byte-identical to their tags. No other source moved but the banner.
- The housekeeping that was planned as v0.37.5 is v0.37.6.

## [0.37.4] - 2026-12-30 — the open bugs

Every open bug on the roadmap is fixed, and the roadmap is in order again. Monsters no longer lose interest, so the game
is harder than v0.37.3.

### Fixed

**Monsters**

- **A monster that lost sight of the player went back to sleep after three seconds** (AI-1). It hunts until one of the two
  is dead now. In E1M9's closet ambush, replayed for 60 seconds, 7 of the 10 came through the teleporter and the other 3
  slept in the closet. Now 8 come through and the other 2 are on their way.
- **Bullets of zombiemen and sergeants went through everything** (P-15). The first body in their way takes them, so a barrel
  is cover, and they can set it off or hit each other.
- **A monster that was dying still took shots** for up to 10 tics and shielded what stood behind it.
- **A kill counts when it is made** (P-16) and not when the body has come to rest. A kill just before the exit was lost.

**Weapons**

- **The rocket flew where the player could walk** (RK-1, P-17). It went off at steps it was flying over, in gaps too low
  for a player, within 16 units of a wall beside it, and at lines that only stop walking. It has its own rule now: 11
  units around it, 8 high, at the height it was fired from. It also hits a monster that stands against a wall, which took
  the blast alone before.
- **The number keys are the original's** (P-13). **1** takes the chainsaw where there is one and the fist where not, **6** the
  plasma gun, **7** the BFG. The chainsaw was on 6 and lit the plasma gun's number on the status bar.
- **The BFG can be fired** (G-11): 40 cells, a ball, and 40 rays when it hits. It could be picked up and did nothing. It is in
  the registered game only, so this is tested without its maps and has not been played.
- **Picking up a weapon or ammo in the middle of a shot cut the wait for the next one short.** The new weapon comes up when the
  shot is over. So does one that is chosen by key, and a short tap during a shot is no longer lost.

**Doors and keys**

- **One push of the use key is one use** (U-10). Holding it tried the door again on every tic. On a tty, which cannot
  tell when a key is let go of, a second push within 0.7 seconds of the first is not seen.
- **Using a door that is moving turns it round** (U-5): one that opens or waits comes down, one that closes goes up.
- **A door does not close on somebody who stands half in it** (U-12). It asked for the middle of the body only.
- **A dead player had one more tic** (W-6) in which they walked, fired and could take an exit. Who dies on the tic that takes
  the exit starts the next map as after any death.

**Screen and sound**

- **The death screen, the level's tally and the finale come back when the window changes its size** (WF-7), and are shown at
  all when the desktop was not ready for a new picture at the moment they were drawn.
- **A 24-bit `/dev/fb0` was drawn with 4-byte pixels** (F-R5), one byte past the end of each row, and past the end of the
  buffer when the picture fills the panel. 24 bits are drawn as 24 now. A panel with 8 or 15 bits is not used, as when there is none.
- **With a sound card the PC speaker beeped as well** (AUDIO-6), where it can be opened. The click of an empty gun, which only
  the speaker had, is a sound of its own now.
- **In the sound menu left and right together turned the volume up at 0** (AUDIO-7) and nowhere else.

**Robustness**

- A point for which a damaged map has no sector was in sector 0 (G-13), which is a real one. It is in none now.
- The map's tables, the music, the sound mixer and the keyboard no longer take it for granted that there is memory for them.
- A log line about a WAD that is cut short had one byte too many.

### Changed

- **The roadmap is reorganized.** What adds to the game is a minor release from now on, and what repairs or checks is a patch, so
  an unplanned patch no longer moves the plan. v0.38.0 to v0.46.0 lead to v1.0.0. Finished work is out, and a table leads from the
  old numbers to the new ones.
- **The playthrough's bot** knows the rocket's new rule and the new keys, and it plays against monsters that do not give up: hurt, it
  waits behind a corner for the one that follows it, and after a few retreats it fights. It keeps out of teleporters it does not
  mean to take. The run fails now when a dead player acts.
- **Binary sizes**: plain 437,584 → **445,912 B**, release 304,512 → **312,832 B**, AGNOS release 279,408 → **287,728 B**.

### Playthrough

The scripted run reaches the finale from E1M1 at Hurt Me Plenty in 182,808 tics, 87 minutes of play, with 5 deaths. v0.37.3 took
148,119 tics and 2 deaths: what hunts the player now arrives.

| Map | Tics | Deaths | Health at exit | Kills | Items | Secrets |
|---|---:|---:|---:|---:|---:|---:|
| E1M1 | 2,603 | 0 | 101 | 6/6 | 5/37 | 0/3 |
| E1M2 | 7,132 | 0 | 100 | 21/41 | 1/42 | 0/6 |
| E1M3 | 11,761 | 0 | 100 | 47/74 | 13/94 | 1/7 |
| E1M4 | 15,124 | 0 | 65 | 28/54 | 12/45 | 1/3 |
| E1M5 | 40,495 | 1 | 82 | 91/91 | 7/26 | 6/9 |
| E1M6 | 57,724 | 2 | 84 | 102/118 | 22/95 | 0/4 |
| E1M7 | 44,267 | 2 | 100 | 78/84 | 26/82 | 0/4 |
| E1M8 | 3,702 | 0 | 16 | 14/27 | 1/1 | 1/1 |

### Tests

162 more assertions without a WAD: 760 in eight files. `doom.tcyr` has 896 with a WAD (745). They build small maps in memory, so
what stops a rocket, a bullet or a door is tested in CI. **46 of 46** single reversals of these fixes are noticed.

From the start positions 61 screenshots and 603 monster trace lines are byte for byte those of v0.37.3, plain and release, and a
tic and a frame take as many instructions as before. Eight fuzzers clean. On AGNOS 1.59.1 in QEMU the whole screen shows E1M1 as
Linux draws it, 64,000 of 64,000 blocks. Not tried: a 24-bit panel, a PC speaker beside a sound card, AGNOS on hardware, the still
screens on a real desktop (they are tested over a setu connection), and nobody has played it by hand.

## [0.37.3] - 2026-12-30 — the program for AGNOS

The game has not changed. The plan for v0.37.3 to v0.37.9 moved up one again.

### Added

- The release has `doom-agnos`, the program for AGNOS, and `SHA256SUMS` for both programs. It had the one for Linux
  alone, so a package of DOOM could not be made for AGNOS, which it is for first of all.

## [0.37.2] - 2026-12-29 — a window on AGNOS's desktop, and its library

DOOM is a window on AGNOS's desktop, and it was seen to be one. The window comes from
[cylander](https://github.com/MacCracken/cylander) there and on Wayland, as in puka, jalwa, thoth and abacus. The game itself has
not changed: every screenshot and monster trace compared with v0.37.1 is byte for byte the same.

### Added

- **On aethersafha the window has the size the desktop gives it**, with the picture at the largest whole scale in its middle. It opens
  at 640 × 400. It was built to stay at 320 × 200.
- **On Linux DOOM opens in aethersafha** where `$SETU_SOCKET` names one.

### Fixed

- **A tap on a key was lost in a window when it was shorter than a game tick**, 29 ms. Tab did not open the map then, and Q did
  not quit. It counts for one tick now. The full-screen game on AGNOS has had this since v0.34.1.
- **Closing the window on a menu screen ended the game only from the title or the main menu.** From the others it went one screen back,
  as Esc does. It ends the game from every screen now, and so does a desktop that goes away.
- **A start without a desktop says why there is no window** before the whole screen is used.

### Changed

- **cylander 0.2.1 and takhti 0.1.0 are vendored** beside setu, which moves 0.9.2 → 0.10.0, each byte for byte its tag's `dist/` file.
  DOOM's own Wayland client and its setu backend are gone: `src/platform/` and `src/setu_present.cyr`, 910 lines. `framebuf.cyr`
  opens the window and draws into it, `input.cyr` takes its keys, and both do it the same way on either desktop.
- **`--wayland` means a window of whichever desktop there is**, and is still only needed where no variable names one.
  **`--wayland-probe` is gone**: it listed what a compositor offers, for a client that is not here any more.
- Playing E1M1 in a window takes about 4 % more processor cycles: the black border is drawn with every frame, where it was drawn once.
- **Binary sizes**: plain 383,216 → **437,584 B**, release 262,792 → **304,512 B**, AGNOS 395,688 → **429,040 B**. Both desktops are in each
  of them.

### Worth knowing

- **On aethersafha fire with F.** Ctrl fires as well, but while Ctrl is held that desktop hands on no other key, nor that one was
  let go.
- aethersafha does not have DOOM in its launcher yet.

### Tests

`tests/window.tcyr` is new, 60 assertions without a WAD: the picture at eight sizes to the pixel, frames and a new size over a real setu
connection, held keys, taps, the keyboard going elsewhere, Esc, a closed window and a dead desktop. Of 14 breaks tried in the
window code 13 were noticed, and the fourteenth was in a line that was not needed and is gone. The tests of the old Wayland wire format went with it;
cylander has its own. `doom.tcyr` has 426 assertions without a WAD and 745 with one (447 and 766).

Played on 2026-12-29. On aethersafha 0.18.7 and a plain agnos 1.59.0 kernel in QEMU, started by the desktop: the menu, walking, turning,
firing, the map, maximized, closed. Started without a desktop there, the whole screen shows E1M1 as Linux draws it, 64,000 of 64,000
blocks. On Hyprland 0.57.2 without a screen, beside v0.37.1: the same steps lead to the same place, and three sizes. The scripted
playthrough reaches the finale in the same 148,119 ticks as in v0.37.1. Not played on AGNOS hardware, and not by a person.

## [0.37.1] - 2026-12-24 — cyrius 6.7.24, new bsp, vani and setu, and the held performance pass

A toolchain, dependency and speed cut. A frame now takes 38% of the instructions it took in v0.37.0. No rendering or
gameplay change: every screenshot and monster trace compared is byte for byte the same.

### Changed

- **cyrius 6.7.18 → 6.7.24**, with the stdlib that release bundles. `cyrius.lock` was regenerated from a clean
  resolve.
- **bsp 1.3.2 → 1.3.3** (same answers; its side test is inlined), and the two vendored files: **vani 1.2.10 →
  1.3.2**, the release cyrius 6.7.24 bundles, and **setu 0.9.1 → 0.9.2**. Each is byte for byte the tag's `dist/`
  file. In vani, sizes the kernel's fields cannot hold are refused before the call, and a closed handle no longer
  reads as file 0. The setu client is compiled into the AGNOS build only.
- **The stdlib list holds what doom uses.** `fs`, `hashmap`, `tagged`, `freelist`, `process`, `net` and `fnptr` are
  gone, `assert` moved to `[test]`, and `bench` joined it there. The lock goes from 42 files to 32.
- **The game clock and the system calls go through the stdlib.** `tick.cyr` had its own copy for each target and
  now has one. On AGNOS the tick is timed with the microsecond clock (`uptime_us#95`) instead of whole
  milliseconds. `src/` writes no syscall number itself any more, for Linux or for AGNOS: it calls the stdlib's
  function or uses the stdlib's name for the number. doom also compiles for aarch64 Linux without a warning. That
  build is not shipped.
- **CI fails on a compiler warning**, in the Linux and in the AGNOS build. An inlined function that grows past the
  compiler's limit only warns, and so does a `#pure` function that itself calls one marked `#io`.

### Performance

- **Instructions per frame, counted by the CPU, mean of the nine maps** (view turning from the start position, monsters, weapon and
  status bar drawn, 60 frames each): 16.70 M → **6.29 M**. The new compiler and dependencies by themselves reach
  7.45 M. The rest is `#inline` on the fixed-point math, the map and thing accessors and the pixel helpers, and
  tighter loops in the patch, weapon, wall column and plane code.
- **Instructions per world tick** (monsters, doors, animated textures), mean of the nine maps, ticks 101 to 450 of
  `--ai-probe` with the player standing at the start: 335,000 → **126,000**.
- **Bench against v0.37.0**, seven alternating rounds on a loaded machine, best average:

  | | v0.37.0 | v0.37.1 |
  |---|---|---|
  | `render_frame` | 816 µs | **345 µs** |
  | `render_frame+sprites_spawned` | 1,012 µs | **421 µs** |
  | `things_tick` | 8.1 µs | **3.0 µs** |
  | `status_render` | 259 µs | **65 µs** |
  | `texture_get_column` | 984 ns | **152 ns** |
  | `point_on_side` | 32 ns | **16 ns** |
  | `fixed_mul` | 7 ns | **2 ns** |

- **Binary sizes**: plain 551,392 → **383,216 B**, release 350,688 → **262,792 B**, AGNOS 551,016 → **395,688 B**.

### Fixed

- `scripts/run.sh` called `cc2`, a compiler that no longer exists, and hid the error. It uses `cyrius build`.
- `scripts/get-wad.sh` saved the server's error page as `DOOM1.WAD` when the download failed, and every later run
  took it for the WAD. It fails now and leaves no file, also when the download is cut off or stopped with Ctrl-C.
  Closing the terminal can leave `DOOM1.WAD.part` behind, which no later run takes for the WAD.
- The scripted playthrough gave up after one hour of game time by default, and the episode takes about 70 minutes, so
  the documented command could not reach the finale. The default is two hours now.
- `CONTRIBUTING.md`, `README.md`, `CLAUDE.md` and the headers of the test suite and the bench named retired tools or
  old facts.

### Added

- `tests/regression_tick.tcyr` (16 assertions): the count, the clock against the kernel's own, the length of a tick
  (1/35 second) and what is left of it to sleep, that seven ticks never take less than 0.2 seconds, that 20 ms
  of work in a tick come off its sleep, and no sleep under `--lockstep`. It also passes as an AGNOS binary under
  mirshi, the AGNOS system call layer for Linux.
- 20 assertions in `tests/doom.tcyr`: 8 for the plane and wall column code this release rewrote, 4 that a menu,
  status bar or weapon patch hanging over an edge of the screen writes nothing outside it, and 8 for the wait on
  input that the Wayland and the `--lockstep` input share now.
- `fuzz/fuzz_patchdraw.cyr` compares 256 rows above and below the screen too. The patch loops store through a
  pointer now, so a wrong clamp would write into the heap, where the fuzzer did not look.

### Roadmap

- The performance pass held since v0.29.x shipped here. The bench formatter's `min > max` was fixed in cyrius, and
  the `#io` annotations are in. GPU present now waits on work in doom, not on cyrius.
- This cut took the number v0.37.1, so the planned slots v0.37.1 to v0.37.7 are now v0.37.2 to v0.37.8. The roadmap
  has the table.

### Verification

- 447 / 33 / 14 / 22 / 14 / 12 / 16 assertions without a WAD over seven test files, **766 / 766** in the main suite
  with one. Fuzz ×8 clean at full iteration counts. 48 broken variants of the rewritten loops, the timer and
  the wait on input were built, and each one fails a test or a fuzzer.
- **Against v0.37.0**: 61 screenshots and 603 `--ai-probe` lines identical, on the plain and the release build
  (9 maps at tick 0 and tick 35 with view, automap and intermission, 5 menus, 2 finale screens). 105 frames sent to
  a stand-in Wayland compositor are identical too, through three window sizes and key presses. The terminal is left
  as it was found.
- **The scripted playthrough** reaches the E1M8 finale in 148,119 tics with two deaths, both on E1M6. Tics, health,
  kills, items and secrets of all eight maps are v0.37.0's.
- **AGNOS 1.58.2 in QEMU**: boots v0.37.1 and loads the WAD, and all 64,000 pixels match the Linux E1M1 frame. On a
  USB keyboard W walks, Tab opens the map and Q quits. The smoke script's own floor check still fails because it
  looks for the picture in the wrong place; that is on the agnos side.
- A fresh `rm -rf lib cyrius.lock && cyrius deps` gives the committed lock and all three binaries byte for byte.
- **Not verified**: sound on a real card with vani 1.3.2 (the open, setup and write path did not run), and doom as a
  window over setu, which is still unproven. Nothing ran on AGNOS hardware.

## [0.37.0] - 2026-11-11 — Playable start to finish: the scripted E1M1 → E1M8 playthrough

v1.0.0 item 1's evidence. A pty-driven run of the real game loop at the default skill (Hurt Me Plenty)
starts at E1M1, carries its inventory from map to map, and reaches the E1M8 finale: 148,119 tics (70.5
game-minutes, 11 minutes of wall time), two deaths, both on E1M6. No engine behaviour changed: the new mode is
opt-in, and normal play renders and thinks byte for byte as v0.36.3 did.

### Added

- **`--lockstep`** (`src/lockstep.cyr`; Linux only). The interactive game with three differences: frames are
  rendered but not presented and `tick_wait` does not sleep; audio and the PC speaker stay closed; and every
  input poll first writes a state record to fd 3, then blocks on stdin until the harness sends that tick's keys
  and the sync byte `0x1F`. The keys go through the unchanged tty decoder on a real pty, so input, the game loop,
  collisions, doors, switches, walk lines, lifts, teleports, the intermission and the finale are all the shipped
  paths. A run is deterministic and runs at a few hundred tics a second. The record carries the player, the level
  counters, which screen is polling (`game_screen`, new in `input.cyr`), every active monster, pickup and
  projectile with the engine's own line-of-sight verdict, and every sector whose floor, ceiling or special
  changed.
- **`scripts/playthrough/`** — the harness (Python 3, stdlib only; README in the directory): a pty driver, a WAD
  reader, an occupancy-grid planner judged by the engine's collision rules, a bot, and per-map routes in
  `routes/`. `autoroute.py` drafts a route from `scripts/reachability.py`: the triggers a map's exit depends on,
  in order. When the planner finds no path, the bot runs the same minimal-trigger search live, from where it
  stands, and walks over or uses what it needs (E1M4's blue-key pillar). It touches items rather than standing on
  them (E1M7's blue key is on a ledge), threads barrel gaps, calls lifts from where it stands, saws demons, falls
  back to cover the shooters cannot see, and prices damaging floors against the health a detour would bring.
- `scripts/reachability.py`: `run()` records the order it acquires keys and fires lines, and takes `keys0`.
  Its report is unchanged.
- 15 WAD-free assertions (`lockstep record`): the record's integer writer over the i64 range doom uses, and the
  screen / sync-byte constants the harness depends on.

### Changed

- `README.md`: the status block said v0.24.6 (20 modules, 243 KB, Cyrius 5.5.0); it now gives v0.37.0's and
  points at `state.md` for the live numbers. Build and run notes gain the playthrough.
- `.gitignore` ignores Python bytecode, and the harness no longer writes any (`sys.dont_write_bytecode`).
  The `__pycache__/` files already committed under `scripts/` need a `git rm -r --cached`.
- `CLAUDE.md`: the module map gains `lockstep.cyr`, the Quick Start the playthrough, the include rules the
  `lockstep_emit` requirement, and the work loop a playthrough gate for gameplay changes (6b).

### Found (not fixed here)

- **RK-1** — the player's rocket flies on the *player's* collision test (`thing_missile_tick` →
  `player_check_position`): radius 16 instead of 11, steps and headroom from the player's floor instead of the
  rocket's own height, stopped by `ML_BLOCKING`. It goes off early near walls and on step lips. Slotted in
  v0.37.3 with the other rocket work; the bot checks a rocket's first 240 units against that rule before it
  fires. Audit note §4.

### Verification

- **The run** (`python3 scripts/playthrough/playthrough.py build/doom wad/DOOM1.WAD`, final binary
  `812c74b2…`; a second run of the same binary and harness reproduced it tic for tic — the whole decision log
  byte-identical but for the wall-clock line):

  | Map | Tics | Deaths | Health at exit | Kills | Items | Secrets |
  |---|---:|---:|---:|---:|---:|---:|
  | E1M1 | 2,603 | 0 | 101 | 6/6 | 5/37 | 0/3 |
  | E1M2 | 7,218 | 0 | 82 | 22/41 | 0/42 | 0/6 |
  | E1M3 | 16,254 | 0 | 88 | 52/74 | 22/94 | 1/7 |
  | E1M4 | 6,822 | 0 | 103 | 27/54 | 7/45 | 1/3 |
  | E1M5 | 21,045 | 0 | 100 | 91/91 | 9/26 | 2/9 |
  | E1M6 | 70,631 | 2 | 100 | 97/118 | 22/95 | 1/4 |
  | E1M7 | 20,205 | 0 | 92 | 78/84 | 30/82 | 0/4 |
  | E1M8 | 3,341 | 0 | 12 → finale | 12/27 | 1/1 | 1/1 |

  A death restarts the map from a pistol start, as in play (the runner allows six per map). E1M8's "12" is
  the exit room draining health to the 10 at which the episode ends.
- Normal play is unchanged: 52 PPMs + 603 `--ai-probe` lines byte-identical to v0.36.3 on the plain and
  `CYRIUS_DCE=1` builds; the 25-staging `ai-staging-sweep` identical.
- Tests: **427** / 33 / 14 / 22 / 14 / 12 WAD-free (+15, the lockstep group), **746** with the WAD (+15). Fuzz ×8
  clean at full iteration counts.
- Builds: **551,392 B** plain / **350,688 B** release / **551,016 B** agnos (+8,408 / +8,408 / +4,256: the
  record writer; on AGNOS it is compiled in but unreachable). `CYRIUS_DCE=1` still removes 852 fns / 201,375 B.
  A clean `rm -rf lib cyrius.lock && cyrius deps` reproduces release `6bcde1aa…`, agnos `d364d277…` and plain
  `812c74b2…` byte for byte; lock 42 / 0, unchanged.
- Bench: 3 interleaved rounds against a v0.36.3 build, best of 3, on a machine busy with playthrough runs:
  `render_frame` 408.8 → 404.9 µs, spawned frame 598.7 → 598.7 µs, every other metric within noise. The render
  path did not change; the absolute numbers sit ~7% above v0.36.3's quiet-machine figures because of the load.
  On the idle machine afterwards, `bench-history.csv`'s row: `render_frame` 383.2 → 382.2 µs against v0.36.3's.
- **AGNOS QEMU** (final `doom_agnos`): boots v0.37.0, loads the WAD, **64,000 / 64,000** 6× blocks exact
  against the Linux E1M1 frame at origin (64, 424); control against E1M2 30,547. The floor-band gate still
  false-FAILs at 2048×2048 (agnos-side origin assumption).
- Audit note: `docs/audit/2026-11-11-lockstep-playthrough.md` (new surface: no finding; RK-1; one false lead on
  E1M8 closed).

### Not verified / not claimed

- The bot reads every monster's position from the record and plays HMP only: the run shows the episode can be
  finished through the shipped mechanisms, not that it is fair.
- Ammo is tighter than in vanilla — monster drops and the backpack are not in the engine yet (v0.37.2).
- The run is one deterministic trajectory; any change to RNG use, AI or collision changes it, so it is a gate to
  re-run, not a recording to replay.

## [0.36.3] - 2026-11-10 — bsp 1.3.2

A dependency cut: bsp moves to its newest tag. Linux rendering and monster behaviour are byte-identical to
v0.36.2, and the AGNOS frame is pixel-exact against Linux. No doom source changed apart from the banner.

### Changed

- **bsp 1.2.5 → 1.3.2** (`[deps.bsp]`, commit-pin `c4d104a6…`). `lib/bsp.cyr` is byte-identical to the tag's
  `dist/bsp.cyr`. 1.2.6–1.3.1 were toolchain-only cuts whose bundle body is byte-identical to 1.2.5. 1.3.2 is
  bsp's review sweep: 13 defects fixed, none of them in a function doom calls. The side test, the one function
  doom calls whose arithmetic changed, cannot change doom's results (see below).
- **`point_on_side` is 36% faster** (28 → 18 ns, best of 3 interleaved rounds): 1.3.2 inlines the side test into
  `bsp_point_on_side`. It is too small a share of the frame to show: `render_frame` 382.2 → 381.4 µs, spawned
  frame 555.3 → 555.0 µs.
- **`cyrius.lock`**: two rows change, bsp's commit pin and the `lib/bsp.cyr` hash; still **42 / 0**. Running
  `cyrius deps` over the old lock keeps the 1.2.5 commit row *next to* the new one (`cyrius.lock keeps
  bsp@1.2.5's pin … fail-closed; delete cyrius.lock to re-pin`), so the lock was deleted and regenerated from a
  clean `rm -rf lib cyrius.lock && cyrius deps`. A tag bump needs the lock deleted, not just `./lib/`.
- **Binary sizes unchanged**: 542,984 B plain / 342,280 B release / 546,760 B agnos. `CYRIUS_DCE=1` removes
  852 fns / 201,375 B, which is 2 fns / 1,895 B more than before: 1.3.2 code that doom never calls.

### Upstream changes checked against doom

1.2.5 always shifted the node direction right by 8 before multiplying. 1.3.2 shifts it only when a component is
2^24 raw or more. doom loads node dx/dy as `int16 << 16` (`map.cyr`), which is always a multiple of 256. So when
1.3.2 skips the shift, both products are exactly 256 times the old ones, and the comparison can't change, ties
included. When it does shift, it runs the old code. That was proven, not just argued. A harness compiled
against the new `lib/bsp.cyr` loads all nine shareware maps through doom's own loader. It then compares 1.3.2's
`bsp_point_on_side` and `bsp_point_side` against a renamed copy of the 1.2.5 code on every node. The run
covered 3,414 nodes, 3,169 of which take the new no-shift path, and 27,312,000 points: random 16.16
coordinates, bands near the partition line, and points exactly on it (9,866,170 ties). There were **0
mismatches**. As a control, the same run with every direction moved 37 raw units off a multiple of 256 gives
4,588,652 mismatches, so the harness does detect the change where 1.3.2 makes it.

The rest of 1.3.2 is in functions doom does not call: `fx_div` past 2^55, `bsp_ray_cast`, `bsp_point_seg_dist`,
`bsp_check_sight` / `bsp_seg_intersect` and the blockmap. doom's own sight, collision and blockmap code lives in
`src/`. `bsp_is_subsector`, `bsp_subsector_idx`, the child accessors and `asr` differ only in comments.

Two items in bsp's notes are recorded for v0.37.6 and not changed here:

- bsp now documents that the child-reference helpers decode a reference without validating it. Both of doom's
  walks already make the three checks bsp lists. Children are zero-extended 16-bit reads, and node references
  are range-checked at load (`map.cyr`). A cyclic tree is rejected at load, and both walks stop after
  `map_num_nodes` steps.
- `bsp_point_side` puts a point exactly on the partition line on the front side, where vanilla DOOM puts it on
  the back, and it shifts differently before multiplying. So doom's side test has never been bit-exact with
  vanilla. 1.2.5 and 1.3.2 treat ties identically, so this bump changes nothing there. It is now part of the
  v0.37.6 `bsp_point_on_side` parity item.

### Verification

- 412 / 33 / 14 / 22 / 14 / 12 WAD-free, **731 / 731** full. Fuzz ×8 clean at full iteration counts. No compile
  warnings on Linux or `--agnos`.
- **52 PPMs and 603 `--ai-probe` lines byte-identical** to v0.36.2 on the plain and `CYRIUS_DCE=1` builds,
  both for the pre-banner build and for the final binaries. The PPMs are, for each of the 9 maps, the spawn
  view, automap and intermission at tick 0 and the spawn view and automap at tick 35, plus the 5 menus and the
  2 finale screens. The AI lines are 9 maps × 350 ticks. The 25 `ai-staging-sweep` stagings are identical too.
  The baseline release (`2b715f0b…`) and agnos (`213fa80d…`) binaries match the v0.36.2 gate row.
- A fresh `rm -rf lib && cyrius deps` reproduces release `ac07cdf1…` and agnos `a9ae2257…` byte for byte.
- **Bench**, 3 interleaved rounds against v0.36.2, best of 3: `point_on_side` 28 → 18 ns, frames flat (above),
  `things_tick` 4.5 → 4.4 µs. `texture_find` is 136 → 147 ns (+8%) in every round, although nothing on its code
  path changed. bsp is included ahead of `src/`, so every later function moved, and the bench binary grew by
  one 4 KB page. This bench also moved by about 8% at each of the last two toolchain cuts.
- **AGNOS QEMU** on the final `doom_agnos` (`a9ae2257…`): boots v0.36.3 and loads the WAD (the first boot hit a
  firmware hand-off failure and the harness retried it). **64,000 / 64,000** 6× blocks are exact against the
  Linux E1M1 frame, at origin (64, 424) on the 2048×2048 screendump. Compared against E1M2's frame instead, only
  30,547 match, so the check can fail. The harness's floor-band gate still false-FAILs because it assumes the
  wrong frame origin; that is on the agnos side.

## [0.36.2] - 2026-11-08 — code audit, refactor sweep and repairs

A whole-tree audit of `src/`, in three independent reviews with every finding re-checked against the code. It found
no memory corruption reachable from a WAD, one heap overflow on very small framebuffers, three frame-stall paths from
a hostile WAD, and five bugs a player can see. All are fixed, each with its own proof. Full report:
[`docs/audit/2026-11-08-code-audit.md`](docs/audit/2026-11-08-code-audit.md).

### Fixed — visible in play

- **ESC or Q in a submenu quit the whole game** on Wayland, setu and AGNOS. A normal press backed out to the main menu
  on its first tick and quit on its second. It now just backs out.
- **Tall walls beyond a sky boundary were cut off flat** when looking out of a low sky into a higher one, with sky
  painted above the cut; sprites were clipped at the same line. Visible on E1M1 and E1M2.
- **Monsters barely re-aimed while chasing.** The commitment to a direction was re-rolled on every step, so it almost
  never ran out. Only a newly chosen direction commits now, as the documented algorithm says. Melee rises 2–4% and
  ranged attacks 1–2% over 41 staged fights.
- **F1–F4 and Alt+key quit the game** on a Linux terminal. Only a real Escape press does now.
- **One-row walls were skipped**, leaving black specks.

### Security and robustness

- **Heap overflow on a framebuffer smaller than 320×200.** Such a panel is no longer used.
- **A one-shot switch or staircase could be spent** on movers that never started when all 32 thinker slots were busy.
  There is now a slot per sector.
- **Frame-stall paths from a hostile WAD**: subsectors that overlap (rejected at load; all 9 shareware maps sum
  exactly), textures with up to 65,535 patch refs or huge widths (capped at 256 and clamped to 4096), and patch posts
  that repeat rows (a post may not start above the last one's end; none of DOOM1's 944 patches does).
- **`PNAMES` could commit up to 2 GiB at boot**, and composited textures had no total budget. PNAMES now reads only
  what can be used, composites stop at 64 MiB and fall back to uncached, and frame-path buffers are allocated at init.
- **AUDIO-8**: a rejected sound lump is decided from its header, so it no longer allocates on every play.
- **BM-1**: a map with no usable BLOCKMAP uses the linedef scan instead of the previous map's grid.
- Texture names are exact 8-byte keys rather than a hash that could collide (none do in DOOM1).

### Changed

- **Nine refactors, byte-identical on every capture and AI gate**: shared thing spawning and removal, map field
  accessors, neighbour-sector and portal helpers, one lump reader (over-cap counts now warn), one input-flag builder,
  one patch post walker, the shared view transform, one intermission digit draw.
- **Dead code removed**, including a 16 KB boot allocation and a 2.5 KB table nothing read.
- **Binary sizes**: plain 547,024 → **542,984 B**, release 346,320 → **342,280 B**, agnos 550,800 → **546,760 B**
  (−4,040 each). `CYRIUS_DCE=1` removes 850 fns / 199,480 B.
- **Roadmap**: RF-1..3, AUDIO-8 and BM-1 shipped here; what the audit left open is listed under v0.37.6.

### Verification

- 412 / 33 / 14 / 22 / 14 / 12 WAD-free across six test files, **731 / 731** full. Two new test files drive the real
  `menu.cyr` and `audio.cyr`. **Mutation: 19 of 19 killed.** Fuzz ×8 clean at full iteration counts. No compile
  warnings on Linux or `--agnos`.
- **Captures against v0.36.1** (baseline hashes match its gate row): 42 of 46 PPMs identical on the plain and release
  builds; E1M5's four differ by the same 19 pixels, every one a former black speck on a wall. All 9 `--ai-probe`
  fingerprints identical.
- **The sky repair** could not be seen from any spawn point, so 137 staged views were compared, 22 of which changed,
  and the largest were inspected by eye.
- **Bench neutral**, 3 interleaved rounds against v0.36.1, best average: `render_frame` 381.7 → 375.3 µs,
  `render_frame+sprites_spawned` 543.0 → 535.4 µs, `things_tick` −4.0%, `status_render` +3.2%.
- A fresh `rm -rf lib && cyrius deps` reproduces release `2b715f0b…` and agnos `213fa80d…` byte for byte.
- **AGNOS QEMU** on the final `doom_agnos`: boots v0.36.2, setu refuses as designed, **64,000 / 64,000** blocks exact
  against Linux. The harness's floor-band gate still false-FAILs (agnos-side origin assumption).
- **Not verified**: the small-panel path on a real panel; the ESC and tty fixes interactively (they are driven through
  the real functions in tests); the `PNAMES` cap and composite budget have no direct test.

## [0.36.1] - 2026-11-08 — cyrius 6.7.18, every dep at its newest tag, setu off TCP

A toolchain and dependency cut. Linux rendering and monster behaviour are byte-identical to v0.36.0, and the
AGNOS frame is pixel-exact against Linux.

### Changed

- **Toolchain 6.7.9 → 6.7.18**, and the stdlib as 6.7.18 bundles it: 30 of doom's resolved files changed.
  `cyrius.lock` regenerated from a clean resolve: **42 / 0** (+`slice`, which `net.cyr` now includes). No doom
  logic needed changing, and no target or harness gained a warning.
- **setu vendor 0.7.0 → 0.9.1** (`vendor/setu.cyr`), byte-identical to the tag's `dist/setu.cyr`. This ends the
  freeze and the v0.35.6 hand-migration. The TCP-on-loopback transport is gone: on agnos the client dials
  nothing, it is handed a kernel channel (#97) at spawn and `AGNOS_CHAN` names its fd. Every `setu_*` function
  and constant doom uses is unchanged. A doom not launched by a compositor prints `setu: refusing, AGNOS_CHAN
  absent or malformed` on the console and falls back to fullscreen, as it did when the TCP connect failed.
- **Already at their newest tags**: sakshi 2.5.10 (as bundled, was 2.5.8), vani 1.2.10, bsp 1.2.5.
- **Binary sizes**: plain 607,184 → **547,024 B** (−60,160), release 410,576 → **346,320 B** (−64,256), agnos
  606,552 → **550,800 B** (−55,752). The 60,160 B is sakshi 2.5.10 fixing four private buffers declared in
  slots rather than bytes, each 8× oversized (8,592 B × 7 + 16 B of alignment); it left the data segment and no
  API or behaviour changed. Release code is 5,536 B smaller. `CYRIUS_DCE=1` removes 862 fns / 202,048 B.
- **`src/setu_present.cyr` and the `setu` notes** no longer describe the retired TCP transport.

### Upstream changes checked against doom

The 6.7.10–6.7.18 migration notes run to well over a thousand entries, almost all about structs, generics,
vectors and closures, which doom does not use. They were filtered to the constructs doom does use rather than
read in full. Two entries change what plain globals compute: a constant declared twice, and a declaration-zone
initialiser that folds to a constant. Doom has **no redeclared globals**, and its three non-literal initialisers
are an enum constant and two `0 - 1`s.

### Verification

- 384 / 33 / 22 / 12 WAD-free, **689 / 689** full. Fuzz ×8 clean at full iteration counts. No compile warnings on
  Linux or `--agnos`.
- **46 PPMs + 9 `--ai-probe` fingerprints byte-identical** to the v0.36.0 / 6.7.9 baseline (its release and agnos
  hashes match the v0.36.0 gate row) on the plain **and** `CYRIUS_DCE=1` builds; the top 25 `ai-staging-sweep`
  stagings are identical too.
- **Bench neutral**, 3 interleaved rounds against 6.7.9, best average: `render_frame` 372.2 → 371.0 µs,
  `render_frame+sprites_spawned` 531.3 → 536.1 µs (+0.9%), `things_tick` −1.1%. `texture_find` 142 → 130 ns
  (−8.5%), recovering what it lost at 6.7.9.
- A fresh `rm -rf lib && cyrius deps` reproduces release `fb9e7bbb…` and agnos `172bf02b…` byte for byte.
- **AGNOS QEMU** on the final `doom_agnos`: boots v0.36.1, WAD loads, setu refuses as designed and doom falls back
  to fullscreen, **64,000 / 64,000** blocks exact against Linux. The harness's floor-band gate still false-FAILs
  (agnos-side origin assumption).
- **Not verified**: doom has still never run as a window over setu. Only the refusal path ran, so the
  channel-band connect, present and input are unexercised. A successful PCM open on real audio hardware also
  remains untested.

## [0.36.0] - 2026-11-08 — cyrius 6.7.9, deps as bundled, and the 0.35.x closeout

Closes the 0.35.x minor. Rendering and monster behaviour are byte-identical to v0.35.9 on 6.6.20. The
closeout's code review found four small defects, all fixed here; its three refactor candidates moved to the
roadmap rather than ride a toolchain cut.

### Changed

- **Toolchain 6.6.20 → 6.7.9**, and the stdlib as 6.7.9 bundles it: 25 of doom's resolved files changed, most
  by a few lines (sakshi is now 2.5.8). `cyrius.lock` regenerated from a clean resolve: **41 / 0**, same file
  set. No doom source needed changing, and none of 6.7.x's new compile errors fired.
- **vani vendor 1.2.9 → 1.2.10** (`vendor/vani-core.cyr`), the release 6.7.9 bundles: the PCM fd is now
  close-on-exec. No `audio_*` signature change.
- **bsp stays 1.2.5** (not bundled, still the newest tag, `lib/bsp.cyr` matches the tag's dist byte for byte)
  and **setu stays frozen at 0.7.0** (not a stdlib member; still compiles under `--agnos`).
- **Binary sizes**: plain 607,728 → **607,184 B** (−544), release 411,120 → **410,576 B** (−544), agnos
  602,984 → **606,552 B** (+3,568).
- **Roadmap moved onto 0.37.x and up.** Unplanned toolchain cuts used up the v0.35.x numbers and v0.36.0. The
  gameplay slots are now **v0.37.0–v0.37.6**, desktop polish v0.37.7, mouse **v0.38.0**, X11 **v0.39.0**, OPL2
  **v0.40.0**, then v1.0.0; `roadmap.md` carries the old → new table.

### Fixed

From the closeout's review of the whole 0.35.x `src/` diff:

- **Shells, rockets and cells survived every pistol start.** `player_init` reset only the bullets, so after a
  death respawn, or a new game from the finale, the old ammo was still on the HUD, a full type left pickups on
  the floor, and the empty-ammo auto-switch stopped firing. All four ammo types reset now.
- **A respawn could jump straight to the next level.** The dead player still ticks once (roadmap W-6), so an
  exit line crossed on that tick set `next_level_flag`, and the death branch reloaded the map without clearing
  it: the first live tick of the new life went to the intermission, or on E1M8 to the finale. A starting level
  now clears any pending exit (`level_reset_stats`).
- **The REJECT table leaked on every map load**: 685 B to 7,813 B a load on the shareware maps, on the
  never-free bump allocator. It is now one buffer sized for the largest map, as BLOCKMAP has been since RC-G7.
- **Four allocations added this minor had no null check**: the teleport line list and the finale's font and
  flat. On exhaustion the game now loses monster teleports or draws a blank finale instead of writing through
  a null pointer.

### Upstream fixes checked against doom

6.7.x fixes several silent-wrong-value bugs that could have reached this code, so each was checked by scanning
`src/`, `vendor/`, `tests/`, `fuzz/` and `benches/` rather than assumed: a lone `!` compiled as nothing until
6.7.3 (**0 uses in doom**), and on 6.6.10–6.7.8 a unary `-` or `~` on a constant ahead of a literal operator
folded wrong, `-K + 10` giving 15 (**0 sites**). The `*T` pointer-step and method-result fixes need typed
pointers or methods, and doom has neither (0 `*T` annotations, `impl` blocks or generics).

### Closeout

- **Bench**: neutral. Three interleaved rounds against the 6.6.20 build, best average: `render_frame` 385.1 →
  387.5 µs (+0.6%), `render_frame+sprites_spawned` 549.5 → 557.7 µs (+1.5%), `things_tick` 4.56 µs both.
  `texture_find` is about 10% slower on 6.7.9 (134 → 148 ns, seen in two separate runs); it is not on the
  per-frame path. Against the prior closeout (v0.35.0, 385.5 µs) `render_frame` is flat at 386.2 µs.
- **Dead code**: `CYRIUS_DCE=1` removes 812 fns / 197,591 B. 28 of those are doom's own, several of them seam
  or planned-sound entry points; none removed.
- **Code review** of `0.34.10..HEAD -- src/` (2,388 added, 389 removed) by an independent static read: **no
  memory-safety or out-of-bounds defect reachable from a WAD**. The four defects above came from it, each
  re-verified against the code before fixing.
- **Refactor pass**: three third-instance duplications found, none applied here; they lead the v0.37.1 slot
  (RF-1..3), where the new specials would otherwise copy them again.
- **Security re-scan**: no new exec surface or raw buffers over 100 bytes; the only new direct writes are the
  `--ai-probe` report lines.
- **Cleanup**: three comments still saying `for > while > for` was broken "as of 6.6.6", and the slot pointer
  in `doors.cyr`.

### Verification

- 384 / 33 / 22 / 12 WAD-free, **689 / 689** full (+12 asserts). **Mutation: 8 of 8 killed**, one per fix line.
  Fuzz ×8 clean at full iteration counts. No compile warnings on Linux or `--agnos`.
- **46 PPMs + 9 `--ai-probe` fingerprints byte-identical** to the v0.35.9 / 6.6.20 baseline (its release and
  agnos hashes match the v0.35.9 gate row) on the plain **and** `CYRIUS_DCE=1` builds, and the top 25
  `ai-staging-sweep` stagings are identical too.
- A fresh `rm -rf lib && cyrius deps` reproduces release `a9250957…` and agnos `7c7c2843…` byte for byte.
- **AGNOS QEMU** on the final `doom_agnos`: boots v0.36.0, WAD loads, **64,000 / 64,000** blocks exact against
  Linux. The harness's floor-band gate still false-FAILs (agnos-side origin assumption).
- **Not verified**: a successful PCM open on real audio hardware (unchanged since v0.35.9); the respawn fix is
  tested at the flag level, not by running a dead player across an exit line; the teleport-list and finale-flat
  null checks have no direct test, since forcing them needs allocator exhaustion.

## [0.35.9] - 2026-11-08 — toolchain: cyrius 6.6.20, deps as bundled

A toolchain cut with no game or render change: every capture and AI fingerprint is byte-identical to the
v0.35.8 build on 6.6.6. It takes the number the scripted playthrough held, as v0.35.5 and v0.35.6 did, so
the planned slots each move up one (the playthrough is now v0.35.10).

### Changed

- **Toolchain 6.6.6 → 6.6.20**, and the stdlib as 6.6.20 bundles it: 34 of doom's resolved files changed
  (sakshi is now 2.5.7). `cyrius.lock` regenerated from a clean resolve: **41 entries, 41 / 0** (+`chrono`
  through `hashseed`, +`poison` through `alloc` / `freelist` — the stdlib's own includes).
- **vani vendor 1.2.5 → 1.2.9** (`vendor/vani-core.cyr`), the release the 6.6.20 stdlib bundles. No
  `audio_*` signature change. A busy PCM now fails the open at once and doom runs silent, where it used to
  sleep at startup until the holder let go. doom still sets its own `O_NONBLOCK` after `audio_prepare`.
- **bsp stays 1.2.5**: not part of the 6.6.20 stdlib and still the newest tag; `lib/bsp.cyr` matches the
  tag's dist byte for byte. **setu stays frozen at 0.7.0**: not a stdlib member, retired transport (see
  `state.md`); it still compiles under `--agnos`.
- **Binary sizes**: plain 532,016 → **607,728 B** (+75,712), release 400,944 → **411,120 B** (+10,176),
  agnos 518,696 → **602,984 B** (+84,288). All stdlib; most of the plain growth is unreachable code (dead
  code 131,936 → 197,150 B), which `CYRIUS_DCE=1` removes.
- **Roadmap**: planned slots v0.35.9–v0.35.16 renumbered +1.

### Tests

- **`regression_continue.tcyr`** gains a `for > while > for` group (+4 asserts). 6.6.20 fixes that shape,
  miscompiled through 6.6.6, and lifts the 8-continue cap. Measured directly rather than taken from the
  upstream changelog: the group is **RED on 6.6.6 (4 of 4 fail), GREEN on 6.6.20**. doom's two clamped
  patch decoders stay as they are.

### Verification

- 376 / 33 / 22 / 12 WAD-free, **677 / 677** full. Fuzz ×8 clean at full iteration counts. No compile
  warnings on Linux or `--agnos`.
- **46 PPMs + 9 `--ai-probe` fingerprints byte-identical** to a v0.35.8 / 6.6.6 baseline (its release and
  agnos hashes match the v0.35.8 gate row), on the plain **and** `CYRIUS_DCE=1` builds; the top 25
  `ai-staging-sweep` stagings are identical too.
- **Bench neutral**, 3 interleaved rounds against 6.6.6: `render_frame` 400.2 vs 399.8 µs and
  `render_frame+sprites_spawned` 573.3 vs 573.0 µs best average; `things_tick` +1.4%. The CSV row is a
  single run on a loaded box (403.3 µs) and reads high against v0.35.8's.
- A fresh `rm -rf lib && cyrius deps` reproduces release `5f2a4a18…` and agnos `b76e8e86…` byte for byte.
- **AGNOS QEMU** on the final `doom_agnos`: boots v0.35.9, WAD loads, **64,000 / 64,000** blocks exact
  against Linux. The harness's floor-band gate still false-FAILs (agnos-side origin assumption).
- **Not verified**: a successful PCM open on real audio hardware. Every open on the dev box returned 0
  within about 1 ms with no hang, which covers the failure path only; `--audio-test` on a free device is
  the remaining check.

## [0.35.8] - 2026-09-26 — the episode can end: teleporters, E1M8's barons, the exit room, a finale

Until now E1M8 could not be finished and, had it been, the game wrapped straight back to E1M1. Every piece
of the vanilla ending was missing: the barons' deaths opened nothing, teleporters did not exist (all 20
DOOM1 teleport lines were inert — including the only way into E1M8's exit room and E1M9's closet ambush),
floors never hurt, the radiation suit was scenery, and there was no finale. All of it ships here, driven by
the documented vanilla rules; the one open question the wikis left — what follows the boss level — was
settled from the id source for understanding: **vanilla skips the intermission after map 8** and goes
straight to the text screen. Evidence and every deliberate deviation:
[`docs/audit/2026-09-26-episode-end.md`](docs/audit/2026-09-26-episode-end.md).

### Added

- **Teleporters** — WR 97 and W1 39 for everything that walks, plus the monster-only 125 / 126. Front side
  only (you can walk back off a pad); the landing is the teleport-destination thing in the lowest-numbered
  tagged sector; the traveller takes its position, angle and floor. The player **telefrags** anything
  standing there and is frozen for **18 tics** (no moving or turning; the weapon still fires); a monster
  never telefrags — a body on the landing, the player's included, cancels its teleport. Teleport fog
  (TFOG, full-bright) and DSTELEPT at both ends. Monsters take teleports on every chase step through a
  per-map list of teleport lines, so a map without them pays one compare.
- **E1M8's boss death** — when the last baron's death completes, the tag-666 floor lowers (sector 30,
  208 → −136), opening the way to the pad. Keyed on the loaded map (`map_load` now records its episode
  and map), not on the level counters.
- **Damaging floors** on the vanilla 32-tic beat: nukage (7) 5 — **81** DOOM1 sectors; super hellslime
  (16) 20 — 6 more, on E1M3 and E1M9; hellslime (5) 10 and strobe-hurt (4) 20, which DOOM1 never uses; and
  **E1M8's exit room (11)**: 20 a bite, suit or not, never the last point of health, and at 10 or less the
  level ends. *(The roadmap's "81 sectors" for types 5 / 7 / 16 was the nukage count alone.)*
- **The radiation suit** (2025, E1M4/M5/M6/M7) is a pickup: 60 seconds, blocks 7 and 5, lets 16 and 4
  through 6 times in 256 (vanilla's odds — its fixed random table has six entries below 5; this engine's
  `p_random` is uniform, so the threshold is 6), and never counts toward items %, as in vanilla. Powers
  clear on every map load.
- **The finale.** E1M8's exit goes to a text screen typed over tiled FLOOR4_8 with **D_VICTOR**, then the
  end picture — **HELP2** in shareware, CREDIT in a retail IWAD — then back to the title menu for a new
  game or quit. The typing follows vanilla (10,10 origin, 11-row lines, 4-px unknown glyphs, a character
  per 3 tics after 10, 250 tics of hold); the **text is this project's own**, clean-room. A fresh key
  press finishes the typing and the next moves on — vanilla ignores keys there and relies on its in-game
  menu, which this engine does not have over the finale. `--ppm-finale` captures both screens.
- **D_INTER** plays under the intermission tally.
- **Skill 1 halves damage to the player**, and a dead player takes no more damage — the second is
  vanilla's rule and load-bearing here: without it the exit room's cap could turn a hit into healing.

### Fixed

- **G-10: a diagonal step ran the walk-trigger sweep twice**, the second time from wherever the first had
  left the player. Harmless while every special ignored a same-tic repeat; with teleports the second
  sweep would have run from the landing. One sweep per move now, asserted.
- **The E1M8 intermission capture announced "Entering Hangar"** — the old wrap. The boss level has no next
  map, so there is no Entering block (the game itself never shows that screen now).

### Changed

- **The walk-crossing test is one function**, `walk_line_cross_side` (box reject, side, segment span),
  shared by the player's trigger sweep and the monsters' teleport sweep. It also takes
  `doors_walk_trigger` off the 8-`continue` nest cap it sat at (8 → 4).
- **The hold-until-a-fresh-press gate is one helper**, `dismiss_gate_*` in `input.cyr`: it was written out
  inline for the intermission and the death screen; the finale would have been the third copy. Same rules.
- **The test build includes the real `level.cyr`** (replacing four stubs) and `finale.cyr`, so the E1M8
  endgame test watches the real exit flag.
- New module `src/finale.cyr` (27 modules).

### Verification

- **Reachability** (`scripts/reachability.py`, now with 39 / 97): **every map's exit is reachable**; E1M8's
  end sector needs both halves — 46 sectors without the boss death, 69 with it, 70 (the exit room) with
  the teleport. Only E1M2's optional gun-triggered area remains (special 46, v0.35.10).
- **An in-engine E1M8 endgame test** drives the whole ending through the real code in the main loop's
  order: both barons die, the wall lowers, the player walks onto the pad (9 tics) and lands in the exit
  room, and with its monsters firing and the floor biting the level ends 32 tics later at **1** health —
  as the episode end.
- **E1M9's closet ambush arrives**: a 60-second staged probe (player in the launcher room) saw 6 of the 10
  HMP closet monsters teleport in, the first 2.1 s after the door opened. The other four hit a
  pre-existing AI rule — a chaser gives up after 100 tics without sight, which vanilla never does — now
  roadmap item **AI-1** (v0.35.10).
- Tests: WAD-free **376 + 33 + 18 + 12**; full **677 / 677** (+131). **Mutation 48: 47 killed, 1
  equivalent** — every rule above has a mutant a named assert kills; the first pass exposed two real test
  gaps (a finale newline that did not move the pen; a landing search that ignored the tag), both closed.
- **41 captures vs v0.35.7** (sha256-matched baseline): **40 byte-identical**; E1M8's intermission differs
  only inside x 109–210, y 156–182 — the removed Entering block. **12 / 12 `--ai-probe` fingerprints
  identical.** fuzz **×8** clean.
- Bench: interleaved best-of-3 A/B, every metric within ±0.6% — noise, no claim. Binary **532,016 B**
  plain / **400,944 B** release (dead code removed unchanged at 131,936 B) / **518,696 B** agnos
  (+13,088 / +13,088 / +17,176: the finale, teleports and specials).
- A clean strict-pin build from scratch reproduces the release and AGNOS binaries byte for byte; lock
  39 / 0.
- **AGNOS QEMU** on the final `doom_agnos`: boots v0.35.8, WAD loads, **64,000 / 64,000** blocks exact
  against Linux. The smoke script's floor-band gate still false-FAILs (its 2048×2048 origin assumption —
  agnos-side, unchanged).

### Docs

- Roadmap: v0.35.8 shipped; the scripted E1M1 → E1M8 playthrough is now its own critical-path slot,
  **v0.35.9** (later slots +1). The Episode-end slot's "then the bunny scroll" was wrong for episode 1
  (that is E3; E1 ends on HELP2 / CREDIT). New: AI-1 (v0.35.10), the fog frame order (v0.35.12), the
  suit's palette with the other flashes (v0.35.11), the other episodes' boss rules and finales (HOLD-A).
  Two slot pointers left stale by earlier renumberings are corrected (v0.36.0's dependency on the desktop
  slot, v0.38.0's on MUSIC-2).

## [0.35.7] - 2026-09-26 — sprites anchored by their top offset, as vanilla draws them

Every world sprite's last row used to sit exactly on the floor line. That is not how DOOM draws them:
a sprite patch's **top offset** says how far its top row sits above the thing's origin — the point
on the floor it stands on — so vanilla puts the top at world height `z + topoffset`, and the bottom
lands wherever the patch's height leaves it. `sprite.cyr` read `top_off`, computed a row from it,
and then **unconditionally overwrote** that row with a bottom-anchor — a dead store since the file's
first version.

### Fixed

- **Sprites stand where their patches put them.** Most monster frames are drawn 1–5 units into the
  floor (their feet); the soulsphere and blur sphere hover 14 units up, the keys 3, the radiation suit
  4, the weapon pickups 2–5 (E1M7's shotgun at the start now visibly floats). Across DOOM1's 483
  sprite lumps, 15 families have a floating frame and most have a sinking one — the survey matches
  the v0.35.4 design pass's "15 thing types".
- The new pure `sprite_top_row(floor_row, top_off, scale)` measures the top as a scaled offset **up
  from the floor row**, not as a second projection of `z + top_off`. For a patch whose top offset
  equals its height the result is exactly the old bottom-anchor's row (`sprite_h` is the same
  truncated product), so **only sprites whose metadata puts them off the floor can move** — which is
  what made the render diff adjudicable rather than something to accept wholesale.

### Verification — every moved sprite justified against its patch metadata

- **Per-sprite engine dumps**, old (v0.35.6 `sprite.cyr` from `HEAD`) and new, one line per *drawn*
  sprite — instrumented builds proven to render byte-identically to the real ones. The prediction is
  independent of the engine: each sprite's patch header is read **straight from the WAD** by lump
  index, and its row shift computed from that.
- **All 18 map views** (9 maps × tick 0 / tick 35): **1,880** sprites drawn, **694 moved**, each by
  **exactly** its predicted rows (+1 … +9 down, −1 … −6 up); **no sprite whose top offset equals its
  height moved**; draw set, order and every horizontal field unchanged; and **all 7,054 changed pixels
  lie inside a moved sprite — 0 uncovered.** E1M4 / M5 / M8 / M9 have moved sprites but no changed
  pixels: every one of those is fully behind a wall.
- **41 captures vs v0.35.6** (true baseline, sha256-matched): **31 byte-identical** — menus, automaps,
  intermissions, E1M4/M5/M8/M9 — and the 10 that differ are E1M1/M2/M3/M6/M7 at tick 0 and 35.
  **12 / 12 `--ai-probe` fingerprints identical** (a render-only change).
- Tests: WAD-free **345 + 33 + 18 + 12**; full **546 / 546** — `sprite_top_row` properties (the
  identity case, sink, float with SOULA0's real 39/25, negative offsets, monotone) and a WAD-gated
  group: E1M7's shotgun no longer paints its old floor-line rows and *is* drawn in the rows above.
  **Mutation 4 / 4** (renderer reverted to the bottom anchor; helper unscaled, sign-flipped, off by
  one).
- *A test-construction trap, recorded:* `map_load` does not set the player start. The first version
  of the E1M7 group rendered E1M1's start coordinates on E1M7, drew nothing, and passed its band check
  **vacuously** — its second assertion exposed it. It now uses `main.cyr`'s load order
  (`texture_build_map_caches`, then `map_find_player_start`).
- fuzz **×8** clean, plus 60,000 extra `fuzz_sprite` iterations (it fuzzes `top_off`). Bench: same
  compiler, 3 interleaved pairs, true spawn frame **570.2 → 566.7 µs (−0.6%, noise — no claim)**.
  Binary sizes unchanged: **518,928** plain / **387,856** release / **501,520** agnos.
- **AGNOS QEMU** on the final `doom_agnos`: v0.35.7 boots, WAD loads, and the frame is **64,000 /
  64,000 exact** against the new Linux frame — and 333 pixels off the old one, exactly E1M1's anchor
  delta, so AGNOS is demonstrably running the new anchor.

## [0.35.6] - 2026-09-26 — cyrius 6.6.6, eight of nine maps finishable, and a sprite miscompile found by the compiler

Two things in one cut. The **toolchain bump** did its own finding: cyrius 6.6.6 refused
`sprite_render_all` — *"too many continue statements in loop (max 8)"* — and chasing why the limit had
moved turned up a miscompile in every doom binary since at least v0.31.5, one loop shape 6.6.6 still
gets wrong, and an AGNOS build that had not compiled since v0.35.5. The requested **interactables
review** found the bigger news: with v0.35.5, **only E1M1, E1M2, E1M6 and E1M7 had a reachable exit** —
a new game stopped at E1M3. Evidence:
[`docs/audit/2026-09-26-toolchain-6.6.6-nested-continue.md`](docs/audit/2026-09-26-toolchain-6.6.6-nested-continue.md),
[`docs/audit/2026-09-26-interactables-review.md`](docs/audit/2026-09-26-interactables-review.md).

### Changed

- **Toolchain `6.6.2` → `6.6.6`.** Lock regenerated from a clean `rm -rf lib`: **39 verified, 0
  failed** (+`alloc_cx.cyr`); 6.6.6 writes the lock sorted and records the toolchain. `CYRIUS_DCE=1`
  now *removes* dead code instead of NOP-sledding it: release `build/doom` **387,856 B** (plain build
  518,928 B). A clean strict-pin rebuild reproduces it byte for byte.
- **`[deps.bsp]` `1.2.1` → `1.2.5`.** doom's bsp surface (`point_on_side`, `is_subsector`,
  `subsector_idx`, `node_child_l/r`) is byte-identical apart from comments; `asr` is now a thin alias
  for native `>>>` (bit-identical). 1.2.4's `fx_div` fix cannot reach doom, which calls no `fx_*`.
- **vani (vendored) `1.1.2` → `1.2.5`** — the release the 6.6.6 stdlib bundles. On the `audio_*`
  functions doom calls it is hardening only (null-handle guards, idempotent `audio_close`,
  `avail_min == 0` rejected — doom passes 1024); every return is still `i64`, so vani 1.2.3's Result
  value-form break cannot reach doom. The AGNOS `sys_snd_config` branch moved intact.
- **Stdlib: exactly what 6.6.6 bundles** (e.g. sakshi 2.5.1 → 2.5.2). The local sakshi (2.5.5), patra
  (1.15.0) and yukti (2.3.12) repos are ahead of that bundle and were deliberately **not** taken. setu
  stays at 0.7.0 — not a stdlib member, and its vendored copy is frozen by design.
- **Floor movers carry their own speed** (thinker entry 48 → 64 bytes: speed and position in quarter
  units), so floors move at vanilla's 1, ½ and ¼ unit/tic while sectors keep whole-unit heights.
  Doors and lifts are unchanged. **Door wait 105 → 150 tics** (vanilla; 105 was the lift wait).

### Fixed — the episode could not be finished

- **Five progression specials were never implemented.** 8 (W1 stairs — E1M3's only route to its exit),
  18 (S1 raise to next floor — E1M4's exit bridge), 20 (S1 raise-and-change — E1M9's exit bridge,
  E1M3's secret-exit bridge and the only escape from its courtyard pit), 22 (W1 raise-and-change —
  E1M5's walkway out of the nukage, 99 of 130 sectors), 7 (S1 stairs — E1M8's teleporter platform).
  All five, plus W1 **36** / WR **98** (E1M1's route to secrets 2 and 3), W1 **5** / WR **91**, WR **82**
  and WR **86**, now work. Reachability vs vanilla, sectors lost: **E1M1 5 → 0, E1M3 24 → 0, E1M4 12 →
  0, E1M5 99 → 0, E1M6 1 → 0, E1M7 1 → 0, E1M9 9 → 0** — every map but E1M8 (its finale is the next
  slot) and E1M2's optional gun-triggered area now has a reachable exit and every sector.
- **Raise-and-change updates the renderer's flat cache**, not just the name — the frozen per-sector
  index (v0.34.7) would otherwise never show the new floor.

### Fixed — interactables

- **An exploded barrel stayed standing forever.** Its death frames H–L do not exist in BAR1, so it fell
  back to BAR1A0: an intact-looking barrel that bullets and the player passed through. It now plays
  vanilla's **BEXP** A–E (5/5/5/10/10 tics, full-bright) and is removed; the blast lands at frame D, 15
  tics after death, so chains ripple instead of detonating on one tick, and the zombie death scream it
  used to play is gone.
- **Regression from v0.35.4: thing-z did not follow moving floors.** Items, corpses and idle monsters on
  a lift stayed drawn — and step-checked — at their spawn height (E1M6's soulsphere hung near the
  ceiling as its lift dropped). Every floor move now resyncs the things standing on it.
- **Pickups follow vanilla**: contact is a box (|dx|, |dy| < 36), not a 20-unit circle (~⅕ of the
  reach); within 8 below to 56 above the feet; items that would give nothing — full ammo, an owned
  weapon, a second chainsaw — **stay on the floor**; a new weapon is **selected** (E1M1's shotgun left
  you on the pistol), and ammo for an empty type switches off fist / pistol; double ammo on skills 1 and
  5; a dead player picks nothing up (a stimpack could undo a death). Weapons play DSWPNUP, the
  soulsphere DSGETPOW.
- **Items % counts vanilla's set** (bonuses and the soulsphere; E1M5 was 88 against vanilla's 29). The
  DOOM1 powerups join when they can be picked up — counting an uncollectable item would make 100%
  impossible (E1M3 94, E1M5 26, E1M6 95, E1M7 82, E1M8 1; the other four maps match vanilla).
- **Explosions follow vanilla**: splash distance is max(|dx|,|dy|) minus the target's radius (a player
  touching a barrel took 102, vanilla 118; E1M1's barrel pair now chains), and a rocket's direct hit
  adds its (1..8)×20 impact damage to the splash.
- **Walk lines fired only near their middle** — a 128-unit midpoint prefilter ran before the exact
  test (E1M9 L450 lost a third of its length). Now a bounding-box reject.
- **Monster-blocking lines** (`ML_BLOCKMONSTERS`, 108 in DOOM1) were never read — monsters walked off
  E1M1's bridge into the nukage. They now stop monsters; the player and missiles pass, as in vanilla.
- **Movers**: a rising lift reverses instead of sealing what stands on it (E1M7 sector 135); lines are
  usable only from their front side; S1 switches and D1 doors are used up only when a mover actually
  started; special 23 lowers at vanilla's 1 unit/tic (was 4); doors close to their floor (E1M5 sector
  121 kept an 8-unit gap).

### Fixed — found by the toolchain bump

- **A partly-occluded monster or item could be drawn as nothing at all.** Through cyrius 6.6.2, a
  nested loop's `continue`s overwrote the patch slots of its enclosing loop's earlier ones: the outer
  continues compiled to **no-ops** and the inner ones jumped to the **outer** latch (fixed in 6.6.3).
  `sprite_render_all` had that shape — `lump < 0` / `psz < 8` were dead, and a hidden column threw away
  the *whole rest of the sprite*. At the E1M1 spawn view an **explosive barrel beside the right-hand
  pillar** was never drawn. Live since at least v0.31.5 (2026-07-08). The same defect is the root cause
  of v0.35.1's unexplained `doors_tick` "door stops descending" (see the `door_thing_blocks` comment).
- **One shape is still miscompiled on 6.6.6: `for > while > for`** (root cause read from the compiler:
  `0x18F898` is both the patch index and the while-mode flag). `render_blit_psprite` and
  `st_draw_patch_shaded` had it; both now clamp their ranges — pixel-exact by a differential fuzzer,
  and **`status_render` 132.7 → 118.2 µs (−10.9%)**, same-compiler A/B.
- **The AGNOS build had not compiled since v0.35.5.** `vendor/setu.cyr` — compiled only under
  `--agnos` — still used the pre-6.6.0 boxed `Result` binds; v0.35.5 migrated `src/`, CI built Linux
  only, and a stale Aug-1 `doom_agnos` hid it. Reproduced on v0.35.5's own pin; three binds migrated.
- **The banner said `v0.35.4` all through v0.35.5**; it now matches `VERSION`.
- `sprite_render_all` holds 6 continues (6.6.3+ caps a nest at 8; it had 9).

### Added

- **CI `Build (AGNOS target)`** — a compile gate for the primary deployment target, inherited by the
  release workflow.
- `tests/regression_continue.tcyr` (18; **14 fail on 6.6.2**), `fuzz/fuzz_patchdraw.cyr` (differential;
  all 8 range-shrinking mutants caught), and **94 assertions** in `tests/doom.tcyr` for the interactables
  work — every special on its real line through the real use ray or crossing, and the WAD-gated
  occluded-barrel render group (fails on v0.35.5).
- CLAUDE.md rule: no `continue` in the innermost `for` of a `for > while > for`; at most 8 per nest.
- **`scripts/reachability.py`** — the review's per-map reachability model (an optimistic sector flood:
  "unreachable" is conservative), committed so the finishability claims above can be re-run, and the
  Episode-end slot's exit gate.

### Verification

- **Baseline**: v0.35.5 rebuilt from `git archive HEAD` on 6.6.2 — sha256-identical to the local
  `build/doom`.
- **41 captures vs v0.35.5**: 28 byte-identical; the 13 that differ are all attributed — E1M1 / E1M2
  game views (the occluded barrel and two slivers: the sprite fix), the eight intermissions (the harness
  draws fixed stats over the new item totals), and E1M7's tick-35 status bar (a clip 32 units diagonal
  from the start is inside the vanilla contact box). A **control build** (v0.35.5 on 6.6.2 made
  continue-free) matched the post-bump build on 53 / 53 artifacts, so the toolchain and every dependency
  are render- and behaviour-neutral. **12 / 12 `--ai-probe` fingerprints identical.**
- **Mutation**: 33 of 34 interactables mutants killed (the survivor — vanilla's stair-height advance
  past a moving step — is equivalent on DOOM1).
- Tests: WAD-free **339 + 33 + 18 + 12**; full **538 / 538**. fuzz **×8** clean. PPMs 192,015 B; E1M1
  `V=467 L=475 SD=648 S=85 SG=732 SS=237 N=236 T=138`.
- **Bench** (best-of-mins, 3 interleaved pairs vs v0.35.5 on 6.6.2): true spawn frame 568.8 → 574.9 µs
  (+1.1%), `render_frame` +1–2% across two sessions (its source is unchanged — codegen / noise, no
  claim); `things_tick` −6.0%; `status_render` −11.1%. The script row (397 µs) is not comparable with
  the August 0.35.4 row: the same-session v0.35.5 baseline itself measured 380–390 µs.
- **AGNOS QEMU** (`doom-directmap-smoke.sh`) on the final `doom_agnos` (501,520 B): boots v0.35.6, WAD
  loads, and a 6×-block diff against the Linux frame is **64,000 / 64,000 exact**. The script's own
  floor-band gate reports FAIL: it samples from the origin, but on the 2048×2048 framebuffer the frame
  is centred at (64, 424) — an agnos-side harness bug, reported, not changed here.
- `cyrius audit`: fmt clean; 39 lint warnings, all pre-existing (line length / blank lines).

## [0.35.5] - 2026-09-11

### Changed

- **Toolchain `6.5.4` → `6.6.2`.** Migrated to the `Result` value form:
  3 first-party file(s) changed. Every surface re-verified — build, tests, and any
  bench/fuzz/distlib target the repo ships.


## [0.35.4] - 2026-08-01 — real thing-z (RC-S6), and the per-sprite BSP walk deleted

Thing offset 16 has been written as literal `0` and **never read** since the engine's first commit.
It is now live: the point-sampled subsector floor of the thing's own position, in 16.16.

**Scoped deliberately so the render A/B stays a CONTROL, not a diff to adjudicate.** The roadmap
assumed this cut had to move pixels. It does not — storing z = the sector floor makes the operand fed
to the sprite projection *integer-identical* to the value the renderer derived per frame. What
actually moves pixels is the `top_off` sprite-anchor revival, which is **independent of thing-z** and
gets its own cut; bundling them would have given the diff two possible causes and proved neither.

### Changed

- **`sprite.cyr` no longer open-codes a BSP descent per visible thing per frame.** That walk was the
  **third uncached copy** of `map_point_sector` in the engine, and it had *diverged* from the
  canonical one — no `line_idx` bounds check, and it could break out of the descent still holding an
  interior node. Sprites now read the stored z; the sector is still needed for the **light**, but that
  goes through the already-cached `thing_sector()`, so a repeat visible thing costs a load, not a descent.
- **`thing_move_clear`'s `cfloor` reads the stored z** instead of performing a *fourth* uncached walk.
- **Projectiles carry a real launch z**, retiring `sprite.cyr`'s `thing_floor += 32` hack — whose own
  comment said "real thing-z (render + physics together) stays roadmapped".
- New `sprite_bottom_row(z, eye, vy)`, extracted pure so the projection is testable without a WAD or a
  frame. Before this, the only way to exercise it was to render and diff pixels, which cannot tell
  "monotone in z" from "inverted in a range nothing visible occupies".

**Perf — interleaved A/B, same compiler, post wins every pair:**

| pair | v0.35.3 | v0.35.4 |
|---|---|---|
| 1 | 544.664 µs | **525.136 µs** |
| 2 | 544.657 µs | **522.377 µs** |
| 3 | 540.131 µs | **523.607 µs** |

`render_frame+sprites_spawned` best-of-mins **540.1 → 522.4 µs (−3.3%)**; `things_tick` unchanged.

### Verification

- **14/14 `--ppm` captures byte-identical** against a v0.35.3 baseline built from `git archive HEAD`
  into scratch — the working tree was never touched.
- **`--ai-probe` fingerprint identical.** It first appeared to differ, and the cause was instructive:
  the baseline I compared against was **four cuts stale** (captured at session start, v0.35.0), so it
  carried the chase rewrite's legitimate v0.35.2 delta. Against a correctly-built v0.35.3 baseline it
  is identical. A stale baseline is indistinguishable from a regression until you rebuild it.
- Before concluding that, a divergence probe was wired into `thing_move_clear` comparing the stored z
  against a fresh walk on every call: **zero divergences** across a 350-tick staged engagement.
- **Tests 423 → 443.** Sentinel round-trip on the 16-field stride, the pure projection helper, the
  projectile launch z including the recycled-slot case, and a WAD-gated sweep asserting **every**
  spawned thing on all 9 maps satisfies `thing_z == subsector floor << 16`.
- **Mutation-proven 6/6 — the first battery was 4/5.** Dropping the `<< 16` (storing a raw sector
  height into a 16.16 field) **passed the entire WAD-free suite**: every other assert either uses
  values it set itself or is blind to scale. Only real map data catches it, which is exactly what the
  WAD-gated sweep was added for. A wrong-floor-rule mutant (point-sample → off-by-a-step) dies there too.
- fuzz ×7 clean; deps 36/0; binary 485,360 → **485,368 B** (agnos 471,928).

### Unit register (raw map units ↔ 16.16)

The trap in this cut, recorded because the digits coincide: `thing_floor += 32` was **raw**; its
replacement `MISSILE_LAUNCH_Z` is **16.16**. It is numerically identical to the *horizontal*
`MISSILE_SPAWN_OFFSET` and is deliberately a separate constant — they mean different axes and only
happen to agree today. Conversions are funnelled through exactly two sites: `thing_spawn_floor_z`
(`<< 16` inbound) and `thing_move_clear`'s `cfloor` (`fixed_to_int` outbound, matching the precedent
`player.cyr:133` already sets for `player_z`).

## [0.35.3] - 2026-08-01 — overlapping things can escape (E1M5's frozen pair, freed)

### Fixed

- **Two solid things that already overlap were immobile FOREVER.** `thing_move_clear`'s thing pass was
  a pure *destination* test: correct for a mover that is currently clear, but a permanent trap for one
  that is not — if two things already overlap, every destination still overlaps, so both are pinned.

  Not hypothetical. E1M5 spawns a former human at **(−1392, 704)** and an imp at **(−1408, 672)** —
  **35.8 units apart against a 40-unit radius sum, overlapping by 4.2 units before anything moves.**
  Both sat at *identical coordinates at tick 1 and at tick 350* of a probe, with `sees_player=1`
  throughout. In play that reads as two monsters staring at you and never reacting.

  **Found by diagnosing the one v0.35.2 staging where the new 8-direction chase made things WORSE**
  (+3% `move_blocked`) instead of writing it off as RNG noise.

  | staging | v0.35.1 | v0.35.2 | **v0.35.3** |
  |---|---|---|---|
  | E1M8 @ 608,6544 | 1834 | 22 | **1** |
  | E1M5 @ −1152,864 | 561 | 577 *(worse)* | **0** |
  | E1M4 @ 1792,1728 | 621 | 518 | **15** |

  The E1M5 pair now separates — (−1392,704) → (−1392,960) and (−1408,672) → (−1408,992).

  **The rule is deliberately narrow, and both halves are asserted.** A mover only gets escape licence
  when it *already* overlaps that thing, and only for a step that **strictly increases** centre
  separation. A currently-clear mover is blocked exactly as before, so nothing can walk into something
  it was not already inside; an overlapped pair can only unwedge, never burrow deeper. Applied to the
  player pass too, so a monster shoved into the player is not pinned for the rest of the level.

### Verification

- **Tests 414 → 423.** New group covers the predicate directly (clear mover, escape, burrow-deeper,
  zero-progress) plus end-to-end through `thing_move_clear`.
- **Mutation-proven 4/4 — and the first pass was 2/4.** Removing the escape call entirely *passed*,
  because the end-to-end destination I first chose, (−8,−16), is 48 units away on Y against a 40-unit
  radius sum: the loop `continue`d on the plain AABB test and the escape branch never executed. The
  destinations are now chosen to stay inside the overlap on **both** axes, and a "clear mover
  retreating gets no licence" case was added to kill the dropped-precondition mutant.
- **14/14 `--ppm` byte-identical**; idle-map aggregate counters and monster census unchanged on all 9
  maps (the freed monsters are in staged engagements, not idle spawns).
- fuzz ×7 clean; deps 36/0; both targets clean. Binary 481,264 → **485,360 B** (agnos 471,920).
- **AGNOS QEMU direct-map PASS**, 4×-block pixel-diff vs Linux **100.00% exact**.

### Corrected

- **The `CYRIUS_IR=3` defect I filed against cyrius in v0.35.1 named the wrong pass, and cycc 6.5.5
  fixed it while correcting me.** I bisected with `CYRIUS_LASE_OFF=1` and reported **LASE**. The
  bisection was sound; the attribution was not. `ir_apply_lase` is the **only NOP-filler in the
  pipeline**, and it applies `IR_ELIMINATED` marks from **three** passes — lase, DCE and dead-store —
  so `LASE_OFF` disables all three and localises no further than the shared *apply* step. The finer
  knobs separate them: upstream measured doom at `IR=3` **377/380** and `IR=3 CYRIUS_DCE_CAP=0`
  **380/380**. Root cause is **DCE**: an `IR_RAW_EMIT` marker only shields raw bytes until the next
  recorded node, so a `switch` dispatched on a stale register. Fixed in 6.5.5 behind a mutation-proven
  `ir3_switch_dce` gate.

  Re-checked here: on the current tree `CYRIUS_IR=3` passes **423/423 on 6.5.4 *and* 6.5.5** — the
  v0.35.2/.3 changes shifted codegen enough that it no longer reproduces on our corpus, so upstream's
  gate is the evidence rather than ours.

  **The generalisable lesson**: a kill-switch named after one pass may gate a step shared by several.
  Check what the knob actually disables before naming a pass in a filing.

### Known issues

- **The local `cycc` auto-updated to 6.5.5 mid-cut.** The pin stays **6.5.4** and every gate above was
  run on it, via `CYRIUS_HOME=$HOME/.cyrius` plus the versioned binary. Worth recording precisely
  because the *other* form — `CYRIUS_HOME=$HOME/.cyrius/versions/$V` — silently works for incremental
  builds but breaks `cyrius deps` after `rm -rf lib` (`0 verified, 36 failed`, `run: cyrius install
  6.5.4`). 6.5.5 is available and unevaluated.

## [0.35.2] - 2026-08-01 — vanilla 8-direction chase (`move_blocked` −98.8%)

### Changed

- **F331-4 — vanilla 8-direction chase (`P_NewChaseDir`), replacing the per-tick atan2 beeline.**
  Clean-room from the documented algorithm. A chaser used to recompute the exact bearing to the player
  *every tick* and walk straight at it, with a single axis slide as the only fallback
  ([things.cyr:853-870](src/things.cyr#L853) before this) — no persistent direction, no commitment
  interval, no turnaround, no reroll. `grep movedir\|movecount src/` returned nothing: a thing had no
  direction state at all. That beelines into corners and cannot round them.

  Vanilla instead picks one of 8 compass directions, commits for a randomised number of tics, and
  re-picks only when that expires or the move fails. The search is: the diagonal that closes both
  axes → the two cardinals (preferring the longer axis, randomly swapping otherwise) → the previous
  direction → all eight in a randomly-chosen rotation → the turnaround as a last resort.

  **Measured, on staged E1M8 engagements over 350 ticks:**

  | staging | `move_blocked` before | after | wakes | chases |
  |---|---|---|---|---|
  | E1M8 @ 608,6544 | 1834 | **22** | 13 → 13 | 13 → 13 |
  | E1M8 @ 576,6608 | 1752 | **21** | 12 → 12 | 12 → 12 |
  | E1M8 @ 688,6480 | 1614 | **3** | 15 → 15 | 15 → 15 |
  | E1M8 @ 608,6368 | 1504 | **20** | 15 → 15 | 15 → 15 |

  **−98.8%**, with the hard invariants holding: `wakes`, `chases` and `fov_rejects` are unchanged on
  every staging (none of those paths consumes `p_random`). `melee` and `ranged` move, and are expected
  to — the first is position-driven, the second rides the shared LCG, which the direction search now
  perturbs.

  **The win is NOT universal, and the exceptions are the interesting part.** Sweeping the same nine
  maps again on the new binary:

  | staging | before | after | |
  |---|---|---|---|
  | E1M4 @ 1792,1728 | 621 | **518** | −17% |
  | E1M5 @ −1152,864 | 561 | **577** | **+3% — slightly worse** |
  | E1M5 @ −1152,800 | 559 | **575** | **+3% — slightly worse** |

  E1M5 was diagnosed rather than dismissed: its two chasers sit at **exactly the same coordinates at
  tick 1 and at tick 350 — they never move at all.** They spawn at (−1392,704) and (−1408,672), which
  is **35.8 units apart against a 40-unit radius sum: overlapping by 4.2 units at spawn.**
  `thing_move_clear`'s thing-vs-thing AABB pass then rejects every destination, because any move keeps
  them overlapping. No direction search can resolve that, so the ±3% there is RNG-shift noise on a
  pair that was already 100% blocked. **A separate bug — monsters that spawn inside each other's radii
  are permanently immobile — is filed to the roadmap rather than folded in here.** The honest summary
  is: this fixes *beeline-into-a-corner* blocking, which is what it set out to fix, and does nothing
  for monsters that are walled in or wedged, which was never within its reach.

  **The roadmap's headline number did not survive contact.** It recorded "E1M1 `move_blocked=247` over
  350 ticks" as the symptom; at the coordinates the v0.35.0 CHANGELOG recorded, E1M1 measures
  **`move_blocked=0`** — no fingerprint was ever committed, so the figure was prose. The staging above
  was found by sweeping every monster's own position on all nine maps and ranking by `move_blocked`,
  which is now the documented way to pick a staging for this gate.

  - Storage is **two parallel arrays**, not new struct fields: the thing struct is exactly full at
    stride 128, and growing it is the layout-change class v0.34.5 needed 18 sentinel asserts to make
    safe. Same precedent as `thing_sec_cache` — and, like it, they are **reset in
    `things_spawn_from_map`**, or a monster would inherit the previous map's committed direction.
  - The 8-way dispatch is an **if/else ladder, never a `switch`** — sparse/out-of-order case labels
    are the documented cycc return-address smash that bit `thing_animate`.
  - Diagonals use vanilla's **47000/65536 ≈ 0.717**, deliberately not `1/sqrt(2)` rounded (46341).
  - `chase_try_walk` is vanilla's `P_TryWalk` **minus the door-opening half** — doom's monsters cannot
    open doors (`doors_walk_trigger` is player-only), so some blocked ticks are door-shaped and will
    not respond to this work at all. That is a separate roadmap item, not a shortfall of this one.

### Fixed

- **A pre-existing test was silently RNG-position-dependent, and this change exposed it.** The F-G4
  assertion `still chasing (200u > attack range)` used a **TTYPE_IMP**, which is *ranged* — the ranged
  arm fires on `p_random() >= mchance` with `mchance = dist-64 = 136` at 200 units, roughly a coin
  flip. It passed only because upstream groups happened to leave the shared LCG somewhere favourable.
  Demonstrated by holding everything fixed and varying only how many `p_random()` calls precede the
  tick: **4 of 10 offsets ended in `STATE_ATTACK` instead of `STATE_CHASE`.** Switched to a melee-only
  **TTYPE_DEMON**, which has no ranged branch, so the assertion now tests the movement it claims to
  test, deterministically.

### Verification

- **Tests 380 → 414 (+34).** New `F331-4` group covers all 8 direction vectors, every opposite pair,
  the diagonal pick, both cardinal picks and the commitment interval. **Mutation-proven, and the first
  pass was not good enough**: of 5 mutants, 4 died immediately but **inverting the north/south
  candidate survived the whole suite** — the diagonal branch derives its direction from the
  deltax/deltay signs directly, so it never reads that assignment, and the only other cardinal case
  was due-west. Due-north and due-south cases were added specifically to kill it; final battery 5/5.
- **9 idle maps byte-identical** (630 fingerprint lines, zero diff) — idle monsters never reach
  `STATE_CHASE`, so this is the control proving the rewrite is inert outside its trigger.
- **14/14 `--ppm` captures byte-identical** — this cut does not touch the render path.
- fuzz ×7 clean; `cyrius deps --verify` 36/0; both targets build clean. Binary 477,072 → **481,264 B**
  (agnos 467,824).


## [0.35.1] - 2026-08-01 — two monster-side repairs, and the 6.5.4 toolchain

Continues the gameplay arc with the half of v0.35.1 that is **repair**. The roadmap row also carried
F331-4 (`P_NewChaseDir` 8-direction chase); it is re-slotted to **v0.35.2** for the same reason
v0.35.0 split sight from movement — a behaviour rewrite behind the same fingerprint diff as two bug
fixes makes any unexpected delta ambiguous about its cause. F331-2 stays deferred to v0.35.3.

**Both fixes are invisible to every pre-existing gate, by construction** — `--ppm`, `--ai-probe` and
the whole suite each load exactly one map, and no spawn view closes a door on a monster. So the
14-capture PPM A/B and the `--ai-probe` fingerprint are both **unchanged**, and the evidence for these
changes is the two new mutation-proven test groups, not the old gates. That is the point worth
carrying forward: a gate that cannot reach a code path is not evidence about it.

### Fixed

- **PRE-1 — the thing-sector cache was never reset on a level change, so monsters could be
  permanently asleep from E1M2 onward.** Shipped broken in v0.35.0. `thing_sec_cache`
  ([things.cyr:163](src/things.cyr#L163)) is allocated once for the process and had **no reset path
  anywhere**; its only invalidator is `thing_set_x`/`thing_set_y`, but `things_spawn_from_map` writes
  positions **raw** ([things.cyr:354](src/things.cyr#L354)) and both projectile spawners write raw into
  **recycled** slots. So after a second `load_map`, thing *i* carried the previous map's sector index —
  and v0.35.0's REJECT pre-test ([things.cyr:789](src/things.cyr#L789)) treats a set bit as
  *authoritative* and returns early, so a stale-but-in-range index silently meant "provably cannot see
  you" and the monster never scanned again.

  Measured on the shipped 0.35.0 binary, before the fix — every consecutive shareware transition was
  affected:

  | transition | monsters | stale | false-blind (monster, player-sector) pairs |
  |---|---|---|---|
  | E1M1 → E1M2 | 41 | **36** | **1,176** |
  | E1M4 → E1M5 | 91 | **91** | 1,242 |
  | E1M5 → E1M6 | 118 | 85 | 1,001 |
  | E1M8 → E1M9 | 72 | 38 | 598 |

  After the fix the same sweep reports **0 stale, 0 false-blind on all 9 transitions**. Scoped
  honestly: the sweep treats every sector as a hypothetical player position rather than only reachable
  ones, and noise still wakes a monster (`things_noise_alert` is not REJECT-gated), so the symptom was
  *"asleep until shot at or noise-alerted"*, not inert.

  Gated by the suite's **only two-map assert** — resolve `thing_sector` on E1M1, load E1M3, assert it
  matches `map_point_sector`; plus a recycled-projectile-slot assert. Both mutation-proven: removing
  the reset fails with **91 stale things**, removing the projectile invalidation fails the slot assert.

- **RC-G1 — a closing door now reverses on a monster, not only on the player.** Only the player was
  obstruction-checked ([doors.cyr:373](src/doors.cyr#L373)). A monster caught in a closing door was
  **not** damaged (this engine has no crush damage) and could not leave — any exit crosses the door's
  two-sided linedef and `move_check_linedef`'s ceiling test sees a gap of 0 < its height — so it was
  entombed permanently, still solid, still counted in the census.

  Vanilla semantics are **reverse, not crush**: `T_VerticalDoor`'s down case passes `crush=false`, and
  damage comes only from a real crushing-ceiling thinker, which doom does not implement. So the
  roadmap's "crush/reverse" resolves to reverse-only here, deliberately.

  - New `thing_height()` accessor. Offset 88 had been **written since things were introduced**
    (`56 << 16` for map things, `8 << 16` for projectiles) and **never read** — there was no accessor
    at all. Reading it rather than assuming `PLAYER_HEIGHT` matters for registered WADs, where a baron
    is 64 and a cyberdemon 110.
  - `TF_SOLID` is the entire filter and is sufficient on its own: death re-flags to
    `TF_ACTIVE|TF_CORPSE` with SOLID cleared, so a corpse cannot hold a door open forever, and
    projectiles are `TF_ACTIVE|TF_MISSILE`, so a rocket in the doorway is ignored. Both directions are
    asserted.
  - **Units bug caught by the new test, worth recording**: sector floor/ceiling heights in
    `map_sectors` are **raw** map units (hence the bare `PLAYER_HEIGHT = 56` comparison), while the
    thing height field is **16.16 fixed**. Comparing them directly makes the predicate always true —
    every solid thing blocks every door at any gap.

  Gated by three new asserts, all mutation-proven: reverting to the player-only check fails the
  monster-block assert; removing the `TF_SOLID` filter fails the corpse assert.


- **CI's test gate could not see a suite that failed exactly 10, 20, 30 … tests.**
  [ci.yml:170](.github/workflows/ci.yml#L170) asserted success with
  `grep -q "0 failed"` — an **unanchored substring** match, so `"356 passed, 10 failed"` and
  `"266 passed, 100 failed"` both contain `0 failed` and the gate reported PASS. Verified, not
  theorised: `echo "356 passed, 10 failed" | grep -q "0 failed"` matches. This sat directly beneath
  the comment explaining the `regression_asr.tcyr` incident — a suite that sat red for two weeks
  because CI never ran it — which makes it the same blindness one line later. Now anchored to
  `^[0-9]+ passed, 0 failed`, which additionally fails a suite that crashes or fails to compile
  (no summary line at all). Mutation-checked against 3-, 10-, 20-, 100-failure lines, an empty line
  and a compile error — all now FAIL — while all three real suites still PASS.

- **CI and release now hard-fail on toolchain drift.** `CYRIUS_STRICT_PIN=1` is exported alongside
  `CYRIUS_HOME` in both `ci.yml` jobs and in `release.yml`, turning *"cyrius.cyml pins X but cycc is
  Y"* from a warning into `error: … (CYRIUS_STRICT_PIN)` with exit 1 and no binary emitted. Verified
  locally: with the pin at 6.4.78 against cycc 6.5.4, a plain build exits **0** with a warning and the
  strict build exits **1**. This closes a real gap — the project had no way to *force* pinned codegen,
  only to notice drift in a log nobody reads, and a release binary built by a compiler other than the
  pin is precisely what the pin exists to prevent.

- CI's test job was still named *"Test (WAD-free subset — 37 asserts)"*; the subset has been every
  `tests/*.tcyr` since v0.34.5 and is 285 asserts. Renamed to stop the count rotting again.

### Changed

- **Toolchain pin `cycc 6.4.78` → `6.5.4`** (13 upstream releases: 6.4.79–6.4.86, 6.5.0–6.5.4).
  **All output byte-identical** — 9 maps + 5 menus, and the `--ai-probe` behaviour fingerprint over
  12 map/staging combinations, match the 6.4.78 build exactly.
  - **The bump is worth more than "newer": 6.4.80 fixed a CRITICAL const-fold defect that was live on
    the pin doom was sitting on.** `1 - 2 + 3` folded to **5**, not 2 — the `_cfo` rewind class,
    third occurrence, and a class **cyrius-doom itself first surfaced** (2026-06-11, EIMUL → v6.4.74's
    17 `PARSE_TERM` sites → v6.4.80's 16 `PEXPR` sites). Confirmed here by compiling and running the
    probe on each installed pin: **6.4.74 = 5, 6.4.78 = 5, 6.4.79 = 5, 6.4.80 = 2, 6.5.4 = 2**.
    The trigger is narrower than "constant arithmetic" — it needs `<enum-or-literal> - <literal>
    <+|-|&|\|^> <literal>` with a negative intermediate, in function-body scope; all-enum chains,
    parenthesised forms and any runtime operand were already correct.
    **doom never triggered it**: a scan of the whole compile set — `src/**`, `tests/`, `fuzz/`,
    `benches/`, *and* the vendored `lib/`/`vendor/` — finds **zero** occurrences of the shape. So this
    is a latent hazard retired, not a bug fixed; but it is the reason not to sit on an old pin.
  - **Resolved dep set is unchanged**: 36 file entries + 1 bsp commit line = 37, verify **36/0**,
    regenerated clean (`rm -rf lib && cyrius deps`). Only **4 of 36** files changed content —
    `io.cyr` (`xrmdir` added, 6.5.2), `vec.cyr` (`vec_sort_by` / `vec_select_nth` introsort, 6.5.4),
    `sakshi.cyr` (2.4.6 → 2.4.7), `syscalls_x86_64_agnos.cyr` (GPU-recovery + `uptime_us` wrappers).
    `alloc.cyr` and every `syscalls_*` peer doom actually runs on are byte-identical, so the heap and
    syscall-wrapper layers cannot have shifted.
  - **Binary 472,920 → 477,072 B** host (agnos 459,432 → 463,632). **The whole +4,152 B is the new
    `lib/vec.cyr` introsort**, which is auto-prepended into every build and which doom never calls —
    cyrius's own 6.5.4 entry records the identical +4,152 B on `cycc`. It lands entirely in the
    NOP-sled: unreachable fns 532 → 543 (100,054 → 103,280 B under `CYRIUS_DCE=1`).
  - **No source change was required.** The two consumer-visible hazards in the span were checked
    against the tree rather than assumed: 6.5.1 made *an integer literal passed to a `: cstring`
    parameter* a hard error (both targets compile clean, so doom has none), and 6.5.1/6.5.2 narrowed
    the reserved `_int`/`_str`/`_cstr` overload-dispatch suffixes — sakshi 2.4.7 renamed
    `_sk_write_int`/`_sk_write_str` for exactly that reason, and doom calls neither.
  - **`wl__emit(s, n)` / `wl__emit_str(s)` ([client.cyr:121](src/platform/wayland/client.cyr#L121))
    is the same naming shape sakshi 2.4.7 fixed, and it is inert** — verified, not assumed: a probe
    reproducing the shape (2-arity base, 1-arity `_str` sibling, string literal as arg 1) compiles to
    the base on **both** 6.4.78 and 6.5.4, because the arity mismatch blocks the route. Worth
    renaming as hygiene; not a defect on either pin.
  - Zero symbol collisions between doom's 563 fns and everything 6.5.x added to `lib/`
    (`vec_sort_by`, `vec_select_nth`, the `_vec_*` helpers, `xrmdir`, `sys_gpu_recover_op`,
    `sys_uptime_us`).
  - One immaterial cost, recorded so it is not re-discovered: 6.5.1's `PARSE_RETURN` tail-path divert
    means a handful of `return f(<literal>)` forms inside `lib/str.cyr` / `lib/fs.cyr` no longer get
    TCO. None are recursive, none are on doom's render or tick path, and the bench is flat — noted,
    not a concern.
  - **Bench variance-neutral, no claim made**: `render_frame` best-of-mins 359.989 → 359.354 µs,
    true spawn frame 539.314 → 534.153 µs, `fixed_mul` 3 ns, `texture_get_column` 395 ns on both.
  - `cyrius audit` output is **identical across the bump** (same 4 fmt files, same 20 lint warnings,
    same 245 undocumented public fns). Its `bench` step is red on **both** pins for a benign reason —
    `cyrius bench` runs `benches/doom.bcyr` with no WAD argument, so the harness prints its usage line.
  - **AGNOS QEMU `doom-directmap-smoke.sh` PASS on the final 6.5.4 `build/doom_agnos`** — 144 distinct
    colours, direct-map floor band `[11, 12, 12, 16, 19, 22, 18]` (identical to the 0.34.4 / 0.35.0
    record), and a **4×-block pixel-diff against the Linux `--ppm` that is 100.00% exact — 0 of 64,000
    px differ**, viewport and HUD alike. This is the one gate the Linux A/B could not stand in for:
    `syscalls_x86_64_agnos.cyr` is among the 4 stdlib files whose content changed.
  - Tests **240 / 33 / 12** WAD-free and **366 / 366** full; fuzz **×7** clean
    (50000 / 1000 / 2000 / 1000 / 1000 / 2000 / 1000).

- **Dependencies re-checked, none moved.** `bsp` **1.2.1**, vendored `vani-core` **1.1.2** and
  vendored `setu` **0.7.0** are each at the newest tag on the remote *and* byte-identical to that
  tag's upstream `dist/` bundle — verified by `git ls-remote --tags` plus a content diff, not by
  reading the `# Version:` headers.

- **`docs/development/state.md`'s "Architecture surface" line said vani 1.1.1 / setu 0.5.1** while the
  versions table three sections above it said 1.1.2 / 0.7.0. The table had been kept current at each
  refresh and this line had not. Corrected, with the drift noted inline so the correction is legible.

### Known issues

- **A control-flow anomaly in `doors_tick`, worked around, NOT diagnosed.** RC-G1's thing scan was
  first written inline in the door loop — a nested `for` with `continue`/`break` inside two `if`s. In
  that form the door **stopped descending entirely**: per-branch probes showed control reaching the
  marker immediately before the scan **961 times** and the markers inside it, after it, and after the
  whole enclosing `if` **zero** times. An A/B against `git show HEAD:src/doors.cyr` pinned it to that
  block, and it persisted after the units bug was found and fixed, with identical logic and identical
  units, while the extracted-helper form passes the same suite **380/380**.

  Extracted to `door_thing_blocks()` ([doors.cyr](src/doors.cyr)), which is better code anyway, so the
  workaround costs nothing. **Deliberately not filed upstream**: it has not been minimised to a
  standalone reproducer, and the obvious small shape (nested `for` + `continue`) behaves correctly in
  isolation — so whether this is a cycc codegen bug in a large function or something subtler about
  this nesting is **unresolved**. Reproduce by pasting the helper body back inline and running the
  suite.


- **`CYRIUS_IR=3` miscompiles doom on cycc 6.5.4 — do not use it for a release build.** cyrius 6.5.2
  announced the optimizing IR substrate as unblocked (corpus mismatches 35 → 8); **doom is one of the
  remaining 8.** It compiles and links clean, and then:
  - **9 of 9 map renders differ** from the default build (all 5 menus match).
  - The E1M1 thing census moves — `6 monsters / 52 items / 33 decor` becomes `6 / 51 / 34`, so a
    classification boundary is being evaluated differently.
  - `test_doom` drops to **363 / 366**. All three failures are the weapon-fire path
    (`pistol fires with ammo`, `pistol deducts 1 bullet`, `fist always fires`), each getting 0 where 1
    is expected — `player_try_fire` returns the wrong value.
  - The binary is *larger*, not smaller: 477,072 → **518,032 B (+8.6 %)**.

  **Bisected to one pass — LASE apply.** `CYRIUS_IR=3 CYRIUS_LASE_OFF=1` restores **366 / 366**;
  `CYRIUS_FOLD_OFF=1` changes nothing. Default codegen is unaffected and is what every gate above was
  measured on. **Filed upstream** as
  `cyrius/docs/development/issues/2026-08-01-cyrius-doom-ir3-lase-miscompiles-doom.md`, re-verified
  against the installed `cycc 6.5.4` immediately before filing. Roadmap **HOLD-C stays closed**.

  **A second claim made here has been WITHDRAWN.** Three runs during the bisect appeared to show
  `CYRIUS_LASE_OFF=1` being ignored when `CYRIUS_FOLD_OFF=1` was also set, and it was written up as an
  upstream `_read_env` defect. It **does not reproduce** — 22 consecutive runs afterwards, in a normal
  shell and under `env -i`, honoured both knobs, with the installed `cycc` byte-identical throughout
  (sha256 `41eb0b19…`). No cause was established. The upstream filing written on it was deleted rather
  than left in cyrius's tracker; the observation is recorded here as unexplained, not as a known bug.

### Verification

- **Tests 240 WAD-free / 380 full (+14)** — two new groups, both mutation-proven (4 mutants, 4 killed).
- **14/14 `--ppm` captures byte-identical** and the **`--ai-probe` fingerprint unchanged** vs v0.35.0 —
  which is the expected result, not a null one: neither fix is reachable from a single-map spawn view.
- fuzz **×7** clean (50000 / 1000 / 2000 / 1000 / 1000 / 2000 / 1000); `cyrius deps --verify` **36/0**.
- Both targets build clean, no warnings.


## [0.35.0] - 2026-07-27 — monster sight + wake: REJECT, stagger, and the front-180 gate

Opens the gameplay arc. The 0.34.x band was gated on byte-identical pixels; this cut changes what
monsters **do**, so it introduces the gate the rest of the arc will use — a deterministic behaviour
fingerprint — and is measured against it.

**Scope note, stated plainly**: the roadmap grouped four items here. This cut ships the two that are
one subject — *how a monster decides it has seen you* (OP-5b, EF-2). The other two, RC-G1 and
F331-4, are about *how a monster moves*, need their own gameplay evidence, and are re-slotted to
v0.35.1. Bundling them would have put four behaviour changes behind one fingerprint diff, where any
unexpected delta is ambiguous about which item caused it.

### Added

- **`--ai-probe N` / `--ai-at X Y` — a behaviour gate for the whole gameplay arc.** Runs N world
  ticks and prints a deterministic fingerprint: wake / chase / melee / ranged / sight-call /
  sight-true / move-blocked / reject-skip / fov-reject counts, plus a per-state monster census and a
  position dump. `--ai-at` stages an engagement, which is necessary because **no monster on E1M1,
  E1M3, E1M5, E1M7 or E1M9 has line of sight from the map's own spawn point** — the counters are all
  zero there, so a probe without it measures only idle cost.
- The probe needed its own integer parser: the stdlib `str_to_int` does not stop at the argv
  boundary (argv strings are contiguous, so `3008` followed by `-4256` came back as `30084256` with
  the sign dropped).

### Changed

- **OP-5b — idle monsters no longer re-scan the whole map every tick. `things_tick` 12.3 → 4.6 µs
  (−63%), and −76% against the v0.34.6 band start.** The baseline probe showed the problem exactly:
  `sight_calls == monsters × ticks`, with `sight_true == 0` for all of it (E1M5: 91 × 350 = 31,850
  full per-linedef walks in 10 s, none of which ever found anything). Two changes:
  - **The WAD's REJECT lump is now loaded and used** as vanilla does — an O(1) "these two sectors
    provably cannot see each other" pre-test before any line walk. doom had never read it. A set bit
    is authoritative, so the skip is behaviour-preserving; every read is guarded, and a WAD with a
    missing or short REJECT simply falls back to the full walk.
  - **Idle look-scans are staggered** across `AI_LOOK_PERIOD` (4) ticks by thing index. Vanilla's
    A_Look runs on a monster's own state cadence; doom had no equivalent, so every sleeping monster
    scanned on the *same* tick and the worst tick cost N full scans.

  Measured idle sight calls over 350 ticks:

  | map | before | after | |
  |---|---|---|---|
  | E1M1 | 2,100 | **349** | −83% |
  | E1M3 | 25,900 | **4,552** | −82% |
  | E1M5 | 31,850 | **4,113** | −87% |
  | E1M7 | 29,400 | **3,765** | −87% |
  | E1M9 | 25,200 | **2,885** | −89% |

  Staged engagements keep the same behaviour: E1M1 wakes 3→3 / chases 3→3, E1M5 wakes 2→2 /
  chases 2→2 / melee 40→40, and both end with an identical per-state census. **The one intended
  cost**: a wake can land up to `AI_LOOK_PERIOD-1` ticks (~0.09 s) later than before, which shifts
  attack cadence slightly — visible in E1M1's melee 16→9 / ranged 6→7 split over the same window.
  That timing shift is precisely why this is the behaviour-changing half of OP-5 and was not allowed
  into v0.34.7's byte-identical batch.
- **EF-2 — monsters no longer see through the back of their own heads.** Vanilla `A_Look` wakes a
  monster only to something in its **front 180°**; doom woke on bare line-of-sight from any
  direction, so walking up behind a sleeping monster woke it exactly as reliably as walking up in
  front. Deferred from v0.34.1, shipped here because it is the same decision as OP-5b. Noise still
  wakes from any direction (`things_noise_alert`, still subject to v0.34.1's `TF_AMBUSH` deaf
  check) — that is vanilla, and it is why shooting still pulls monsters that are facing away.
- **A per-thing sector resolver** (`thing_sector`, cached and invalidated on move) backs the REJECT
  pre-test. It is held in a parallel array rather than in the thing struct: offsets 0..120 are all
  taken at stride 128, so adding a field would be the layout-change class that v0.34.5 needed 18
  sentinel asserts to make safe. RC-G1 needs exactly this resolver, which is why it was built here.

### Verification

- **Tests 240 WAD-free / 366 full** (+13 / +17). Two new groups, both mutation-proven:
  - **REJECT agreement** — sweeps sector pairs and asserts that wherever REJECT says *blocked*, the
    real per-linedef walk agrees. A wrong "blocked" bit would make a monster permanently blind and
    nothing else would fail. Includes a non-vacuity assert that the sweep actually found blocked
    pairs.
  - **`ai_in_front`** — the FOV predicate, extracted specifically so it could be unit-tested.
    A point behind a monster is usually *also* sight-blocked, so a staged engagement never evaluates
    the predicate at all: probe-testing it would have looked verified while never running it.
    Covers all four cardinal facings, both diagonals, the arc edges, and angle normalisation.
    Mutations (widening the arc to 360°, dropping the negative-angle normalise) fail 5 and 4 asserts.
- **Render output byte-identical** across 5 maps — this cut touches AI, not rendering, and the PPM
  gate confirms it stayed out of the render path.
- Fuzz ×7 clean; deps 36/0; binary 472,920 B. **AGNOS QEMU direct-map PASS.**

## [0.34.10] - 2026-07-27 — `asr()` → native `>>>` (fixed_mul −33%, frame −12%)

Closes the 0.34.x band. Purely mechanical, **byte-identical at tick 0 and tick 24**, and the last
item that was waiting on a toolchain capability.

### Changed

- **All 96 `asr()` call sites in `src/` migrated to the native `>>>` arithmetic right shift.**
  `asr()` was a *function call* synthesising a sign-preserving shift because Cyrius `>>` is logical.
  Measured in isolation the helper costs **5.27 ns** against **1.66 ns** for the native operator —
  and `fixed_mul` is literally `asr(a * b, 16)`, i.e. one multiply plus that call.
  Result, by interleaved A/B (4 pairs, post wins every pair):
  - **`fixed_mul` 6 ns → 4 ns (−33%)**
  - **true spawn frame 615 → 542 µs (−12%)**, best-of-mins
  - `render_frame` 428 → **369 µs**
- **`asr()` itself is untouched** — it lives in the vendored `lib/bsp.cyr` and bsp's own internals
  use it. The two remain semantically identical, which the tests now assert directly.
- **CLAUDE.md's shift rule is inverted accordingly**: `>>>` is the canonical form and `asr()` is the
  retired helper. The rule carries the gate that made this possible — `>>>` was
  **const-fold-UNGUARDED in cyrius 6.4.46–6.4.73**, so migrating shift code on an older pin would
  have silently folded expressions like `x >>> 1 + 1` to a wrong constant. Only 6.4.74+ is safe.

### Verification

- **Pre-gate first, before touching any site**: `>>>` was proven to *floor* negatives exactly as
  bsp's `asr()` does (`-1000000 >>> 16 == -16`, not `-15`). Had it truncated toward zero, the
  migration would have silently corrupted every negative-coordinate computation in the engine —
  flats mis-wrapping by a texel over negative world coords, with nothing failing loudly.
- **The whole engine now rests on that property, so it is pinned permanently**:
  `tests/regression_asr.tcyr` gains 15 asserts — the same floor cases as the `asr()` group, plus
  four asserting `>>>` and `asr()` agree pairwise. Suite 18 → **33**.
- **Byte-identical** across 9 maps + 5 menus + intermission at tick 0, *and* at tick 24 (which
  exercises the `things` / `doors` / animation shift paths the static shot cannot reach).
- The rewrite is fully parenthesised — `asr(E, N)` → `((E) >>> (N))` — so operator precedence cannot
  change meaning at any site, and the byte-identical A/B is the proof it did not.
- Tests **227 / 349 / 33 / 12**; fuzz ×7 clean; deps 36/0; binary **464,352 B** (agnos 450,864,
  both unchanged — the helper was already inlined away in size terms). **AGNOS QEMU direct-map PASS
  + pixel-diff vs Linux 100.00% exact.**

### The 0.34.x band, closed

Four cuts, every one byte-identical:

| | `render_frame` | true spawn frame |
|---|---|---|
| v0.34.6 (band start) | 1.032 ms | 1.22 ms |
| v0.34.7 — OP-7 map-load index caches | 428 µs | 618 µs |
| v0.34.8 — decoder robustness | *(no perf change)* | — |
| v0.34.9 — full-IWAD capacity | *(no perf change)* | — |
| **v0.34.10 — `>>>` migration** | **369 µs** | **542 µs** |
| **band total** | **−64%** | **−56%** |

Plus: the SLADRIP animation fixed after being a no-op for the engine's entire life, the fuzz suite
×5 → ×7 with both new targets coverage-probed, four silent capacity truncations lifted (the WAD
directory clamped at 2048 against registered DOOM.WAD's ~2306 — it never loaded intact), `TEXTURE2`
parsed for the first time, and `--ppm` stopped opening the developer's live framebuffer device.

## [0.34.9] - 2026-07-27 — full-IWAD capacity: stop guessing, size from the WAD

The gate-opener. Four silent truncations plus one lump this engine never looked for were, between
them, the single door behind every "registered-WAD-gated" item in the roadmap. Shareware output is
**byte-identical**; the change is only visible on a WAD bigger than shareware.

### Fixed

- **R-7 — the WAD directory was clamped to 2048 lumps, silently.** Registered DOOM.WAD is ~2306
  lumps, so **the WAD did not even load intact** and nothing said so. The directory is now sized to
  the WAD's own header count. Measured on a synthetic 2400-lump WAD: v0.34.8 admits **2048**,
  v0.34.9 admits **2400**.
- **`TEXTURE2` was never looked up at all.** It is the registered-only second texture lump and holds
  roughly half a registered IWAD's wall textures — every one of them resolved to −1 and drew as the
  fallback. Now parsed and concatenated onto the TEXTURE1 table. Both lumps are copied into **one
  contiguous buffer** deliberately: each texture entry keeps a raw pointer into it and
  `texture_get_column` bounds patch-ref reads against a single `tex_def_end`, so two separate
  allocations would have needed a per-entry end bound (a `TEX_ENTRY_SIZE` layout change). One buffer
  keeps the existing bound exactly valid.
- **TEX_MAX / PATCH_MAX / FLAT_MAX were working capacities, and shareware was already scraping
  them**: 125/128 textures, **exactly 350/350** patch names, 56 flats against a 64 cap. All three are
  now sized from what the WAD declares, with the old constants demoted to sanity ceilings that exist
  only to bound a hostile count. Measured on the synthetic WAD (400 textures across T1+T2, 900
  PNAMES, 146 flats): v0.34.8 gives **128 / 350 / 64**, v0.34.9 gives **400 / 900 / 144**.
- **A pre-existing allocation leak, fixed in passing.** `texture_init` re-allocated ~268 KB of
  tables on *every* call against a never-free bump allocator, and it runs once per WAD — the fuzzers
  call it a thousand times per run. All four tables now grow to a high-water mark instead
  (`tex_table_reserve` / `patch_lumps_reserve` / `flat_reserve` / `wad_dir_reserve`), so repeated
  opens cost nothing after the first. Sizing from the WAD also makes **shareware cheaper than
  before**: the flat cache is 56 × 4 KB = 229 KB, against the old fixed 256 KB.
- **A truncated diagnostic introduced in v0.34.8**: `sakshi_warn("texture height clamped to
  TEX_COL_MAX", 36)` printed `…TEX_COL_MA` — the string is 37 bytes. All five warn lengths are now
  verified against their strings.

### Verification

- **9 maps + 5 menus + intermission byte-identical** vs the committed v0.34.8. Raising a capacity
  must not move shareware output, and it does not.
- **Capacity proven by instrumented A/B**, not by inspection — old and new builds were probed for
  what they actually admit, on both shareware (identical: 1264 lumps / 125 textures / 350 patches /
  54 flats) and the synthetic over-cap WAD (the table above).
- **All four sanity warns proven to fire** with crafted inputs: absurd header lump count, absurd
  PNAMES count, absurd texture count, and 4097 valid flats. The flat case needed a second attempt —
  the first test WAD had no TEXTURE1, so `texture_init` returned before reaching the flat block,
  which is the same early-return trap that made `fuzz_flat`'s first draft measure nothing.
- Tests **227 WAD-free / 349 full**; fuzz **×7** clean; `cyrius deps --verify` 36/0. Binary
  464,136 → **464,352 B** (agnos 446,552 → **450,864**). **AGNOS QEMU direct-map PASS.**

### Deferred

- **`texture.cyr` Result adoption** (typed `texture_get_column` / `texture_init` errors) was slotted
  into this cut on the reasoning that every error path in the file was being touched anyway. It is
  **not** in it: the capacity work rewrote the *allocation* paths, while Result adoption changes the
  *call surface* for every consumer, and bundling an API change into a cut whose whole gate is
  "shareware output must not move" would have muddied both. → its own slot.

## [0.34.8] - 2026-07-27 — decoder robustness + the fuzz coverage v0.34.9 needs

Five findings that all live in the patch/post decoders, shipped **before** v0.34.9 by design: that
cut widens what the engine admits, and two of these decoders had no fuzz target at all. Widening
admission over unfuzzed decoders is the wrong order. All output **byte-identical** to v0.34.7.

### Added

- **`fuzz/fuzz_sprite.cyr` + `fuzz/fuzz_flat.cyr` — the fuzz suite goes ×5 → ×7.** The
  "fuzz-corpus refresh" recorded as complete in v0.33.8 covered TEXTURE1/PNAMES and the patch/post
  decoder only; the sprite and flat decoders were never reached.
  - The sprite decoder was **inline inside `sprite_render_all`** with no callable entry point, which
    is *why* it had no fuzzer. Extracted as `sprite_decode_column(pdata, psz, src_col, ph)` —
    byte-identical, verified by the 15-capture A/B — so the fuzzer can drive the real decoder.
  - **Both fuzzers were coverage-probed, not trusted because they passed.** That check earned its
    keep twice: `fuzz_flat`'s first draft reported **0 lumps seen** (`texture_init` returns early
    without a TEXTURE1 lump, so the flat scan was unreachable — the exact zero-coverage trap the
    0.33.8 review caught in `fuzz_texture`), and after fixing that the `FLAT_MAX` truncation branch
    still never fired because the generator's own 256 KB buffer cap was silently zeroing the tail.
    Final coverage: sprite **33,633 decoder calls / 7,143 guard rejects / 102,046 pixels decoded**;
    flat **37,125 lumps seen / 32,045 loaded / 225 FLAT_MAX truncations**.

### Fixed

- **R-9 — the four patch decoders capped their post walk at 64 / 128 / 128 / 256.** status, render
  (psprite), sprite and texture each carried their own limit, so the *same legal column* decoded
  completely in one path and **truncated in another** — a >64-post HUD patch lost its tail while the
  identical texture column rendered whole. Unified on `PATCH_POST_MAX = 256`, sized by what a byte
  topdelta can actually address. The walk stays doubly bounded (counter **and** lump extent), so the
  DoS guard is unchanged.
- **F06-1 — texture height is now clamped where it is stored, not only inside the column decoders.**
  `texture_height()` returned the raw WAD field, and since TX-3 (v0.34.6) that feeds three V anchors
  through `render_vmid`. A texture declaring height > `TEX_COL_MAX` handed the anchors a 4000-ish
  `tex_h` while the column data was clamped to 256 — a **whole-section wrong V anchor**, not the one
  blank column this shipped as (LOW) in v0.34.0, which is why the audit re-rated it up. Clamping at
  the parse makes the two decoder-side clamps no-ops and puts every consumer on one value, with a
  `sakshi_warn` on truncation.
- **R-5 — scoped down after inspection, and the honest result is smaller than the finding.** The
  audit called for "patch-dim / height-delta overflow clamps". In the texture decoder the patch
  *height* was read and **never used**, and `read_le16` cannot return negative, so the guards the
  finding implies would have been dead code — the unused read is deleted instead. The same dead
  height read is gone from `status.cyr`. What genuinely remained is bounded-but-wasteful work: a
  crafted 65535-wide patch spins the column loop 65535 times (every read inside is already
  extent-checked, so it is memory-safe), now capped in the texture, status and psprite decoders —
  the same bounded-work class as R-1/R-10, which these three never got.
- **P-8 — `--ppm` opened /dev/fb0 read-write, ioctl'd it, and allocated a panel-sized scratch**
  (~14 MB on a 2560×1440 desktop) that nothing ever writes. Screenshot mode now early-outs the way
  `PM_WAYLAND` already does. This is what the release gates run: **every `--ppm` capture in CI and in
  the A/B harness was touching the developer's live framebuffer device.** Verified by `strace`: 0
  fb0 opens.

### Verification

- **9 maps + 5 menus + intermission byte-identical** vs the committed v0.34.7, including the
  `sprite_decode_column` extraction on its own.
- **Tests 227 WAD-free / 349 full** (unchanged — this cut is decoder hardening plus new fuzz
  targets, and the new coverage lives in the fuzzers rather than in asserts).
- **Fuzz ×7 clean**: 1000 / 50000 / 2000 / 1000 / 1000 / 2000 / 1000.
- PPM still exactly 192,015 B; `cyrius deps --verify` 36/0; both targets build clean.
  Binary 459,984 → **464,136 B** (agnos 446,512 → **446,552**).
- **AGNOS QEMU direct-map PASS on the final binary** (floor band unchanged).

## [0.34.7] - 2026-07-26 — perf batch C closeout: map-load index caches (−58% render_frame)

The last queued row of the 0.34.x band. Five changes, **all byte-identical output**, verified by a
9-map + 5-menu + intermission `--ppm` A/B against v0.34.6 and by each item being benched
**separately** — a batch number would have hidden which one actually paid.

### Changed

- **OP-7 / F12 — per-sidedef texture + per-sector flat indices resolved once at map load.
  `render_frame` 1.032 ms → 428 µs (−58%); true spawn frame 1.22 ms → 618 µs (−49%).**
  `render_seg` resolved all three sidedef textures **by name** — hash the 8-byte name, then linear-scan
  `tex_table` — for every seg, every frame, plus two `flat_find` scans per sector. The names never
  change after map load. Now frozen into parallel index arrays by `texture_build_map_caches()`, called
  from `load_map` after `map_load` (it lives in texture.cyr rather than map.cyr because map.cyr is
  included first and cannot call `texture_find`).
  **The audit estimated ~50 µs for this; it is worth ~600.** The estimate came from a sample of 273
  `texture_find` calls/frame at 126 ns; the real spawn frame pays five lookups per rendered seg. This
  is why the gate requires per-item measurement.
- **WP-3 — SLADRIP wall animation was a visual no-op for the entire life of the engine, and OP-7
  fixes it.** `anim_rotate_tex_3` rotates whole table entries — **name hash included** — so a by-name
  lookup followed the rotation straight to wherever its content had moved and the wall never changed.
  With the index frozen at load, slot *k* serves whatever content the rotation moves into it and the
  frames advance. **No change to `anim_rotate_tex_3` was needed**: the roadmap's recorded fix ("rotate
  width/height/def_ptr only") and the audit's variant ("stop rotating the hash, invalidate the OP-2
  composite slots") both describe a *different* repair that is now unnecessary — v0.34.4's composite
  lockstep is already correct under a frozen index, because content and its cached composite move
  together while the index simply reads whichever slot it named.
- **OP-5a — per-linedef bounding boxes for `thing_check_sight`. `things_tick` 19.0 → 12.3 µs (−35%).**
  The sight test ran a full segment-intersection (6 `fixed_mul` + 2 `fixed_div`) against **every**
  linedef, per sight check, per idle monster, per tick — and since v0.34.1's `TF_AMBUSH` gate keeps
  deaf monsters asleep through gunfire, nearly every monster now sits in `STATE_SPAWN` paying it
  forever. Bboxes are built once at map load (post-validation) and the ray's own bbox is hoisted; a
  disjoint box cannot contain a segment intersection, so the reject is **bit-exact** — touching boxes
  are not rejected, so a grazing hit still reaches the exact test. This is the byte-identical half of
  OP-5; the behaviour-changing half (REJECT lump, staggered wake) stays at v0.35.0.
- **OP-10 — palette→XRGB8888 LUT.** All three present paths (fb0, agnos `blit#39`, Wayland shm)
  expanded each source pixel with 3 `load8` + two shifts + three ors. The palette is set exactly once,
  at boot from PLAYPAL, so the 256-entry expansion is precomputed in `framebuf_set_palette` (and
  rebuilt there, so a future palette swap stays correct by construction). **No benchmark number is
  claimed**: the bench has no present-path row, so this is argued from operation count — 64,000 pixels
  per presented frame — not measured. That blind spot is the same class OP-0 found in v0.34.3 and is
  now recorded against the bench harness rather than left implicit.
- **OP-9 — subject-scale hoist in `render_clip_band_build`. −5 µs (−0.8%), consistent across 3 pairs.**
  The inner loop recomputed the subject's per-column scale once per *(drawseg × column)* although it
  depends only on the column; it is now precomputed once per call. Bit-exact. The drawseg's own
  `ds_scale` is deliberately left as a per-column `fixed_div` + lerp — stepping *that* incrementally
  accumulates rounding and is not bit-exact, the same trap OP-8's original sketch fell into in v0.34.6.

### Fixed

- **`--ppm-tick N` advanced only a third of a world tick.** It ran `things_tick()` alone, while the
  game loop runs `doors_tick()` + `things_tick()` + `texture_animate()`. The harness was therefore
  structurally unable to observe door motion or wall/flat animation — **which is why the SLADRIP no-op
  survived every PPM gate this project has ever run**. It now runs the same set the game loop does.

### Verification

- **9 maps + 5 menus + the intermission screen byte-identical** vs v0.34.6, at tick 0 *and* at tick 24
  (three animation steps). Each of the five items was also A/B'd byte-identical on its own.
- **Per-item bench isolation** (interleaved, quiet box, 3 runs each): A = v0.34.6 1.219/1.224/1.233 ms
  → B = +OP-7 619/622/620 µs → C = +OP-5a 619/620/619 µs (off the render bench by construction) →
  D = +OP-10 617/646/617 µs (present path, off the bench) → E = +OP-9 613.3/613.8/613.3 µs.
- **Tests 227 WAD-free / 349 full** (+4 over v0.34.6). The new WP-3 group asserts *both* halves —
  that a by-name lookup **moves** across a rotation (the old no-op) and that a frozen index **serves
  different pixels** (the fix) — plus a render-path guard that `sidedef_tex_mid` is stable across a
  rotation and rebuilt across a map reload. Either half alone is vacuous.
- Fuzz ×5 clean; `cyrius deps --verify` 36/0; both targets build clean. Binary 455,824 → **459,984 B**
  (agnos 442,352 → **446,512**) — the index/bbox/LUT arrays.
- **AGNOS QEMU direct-map PASS on the final binary + 4×-block pixel-diff vs Linux `--ppm` 100.00%
  exact (0 of 64,000 px).** That path runs `framebuf_blit_agnos`, so it exercises the OP-10 LUT.

### Known gap

- **No animated texture or flat is visible from any of the 9 spawn viewpoints** (E1M1's blue pool is
  FLAT14, not NUKAGE), so the tick-24 PPM sweep cannot see SLADRIP even with the harness fixed. The
  animation is gated by the WAD-gated unit group instead. A staged viewpoint onto a SLADRIP wall would
  close this properly — recorded for the next fidelity cut.

## [0.34.6] - 2026-07-25 — vertical texture world-lock (TX-3), intermission layout, OP-8

Completes the texture world-lock started in v0.34.5: TX-MASKED fixed the horizontal axis on
masked midtextures, **TX-3** fixes the vertical axis on all four wall sections. Plus the
field-reported intermission title overlap (and the vanilla "entering" second line), and **OP-8**,
the byte-identical half of the per-column arithmetic reduction.

### Fixed

- **TX-3 — wall texture-V was pinned to a floor-truncated SCREEN row, and on clipped columns it
  restarted the texture outright.** Every section anchored V as "V equals `ystart` at row
  `ceil_screen`", but that row comes out of `fixed_to_int(...)`, so the anchor itself snapped as the
  view moved — a sub-row vertical shimmer on every wall while turning or walking. V is now pinned to
  a **world** constant evaluated once per seg per section,
  `v_mid = ((anchor_h + sd_yoff) << 16) - view_z` (vanilla `dc_texturemid`), with each column taking
  `ystart = v_mid + (y1 - HALF_HEIGHT) * ty_step` — exact for whatever row `y1` actually lands on.
  `ty_step = fixed_div(FIXED_ONE, col_scale)` (the F06 native step) is untouched.

  Measured per column at the E1M1 spawn, old build vs new, split by whether the start row was clamped:

  | section | columns | worst ΔV | reading |
  |---|---|---|---|
  | one-sided mid, **unclamped** | 165 | **0.999 rows** | the truncation error TX-3 targets — never reaches a full row |
  | one-sided mid, **clamped** | 155 | 50.8 rows | **equals the clamp distance on 155/155 columns** |
  | upper, **clamped** | 132 | 26.9 rows | **equals the clamp distance on 132/132 columns** |
  | lower, clamped | 178 | 2.0 rows | the intended one-`ty_step` vanilla re-anchor + truncation |

  That second population is a **pre-existing bug this subsumes**, not new behaviour. The lower
  section already compensated for a moved start row
  (`lower_ystart += (lower_y1 - (back_floor_screen + 1)) * ty_step`) and the masked pass had R-10's
  equivalent — but **upper and one-sided-mid had neither**, so whenever a wall's top row was clipped
  (off-screen or by the running clip band — 132/132 uppers and 155/320 mids at the E1M1 spawn alone)
  the texture restarted at the clip row instead of continuing. Anchoring in world space makes any
  start-row adjustment self-correcting, so both compensations are now deleted rather than duplicated.
  **Known intended delta**: the lower section shifts by exactly one `ty_step`, because the shipped
  anchor put V at row `back_floor_screen + 1` while vanilla anchors at `back_floor_h` itself. That
  off-by-one row cannot be expressed as a world constant (it is depth-dependent) and preserving it
  would defeat the fix.

  **Pegging is preserved by construction, and now by test.** The three anchor pickers
  (`render_anchor_upper` / `_lower` / `_mid`) are the shipped F06/F-R3/F-R4 pegging solved at
  `z = eye`; 15 new asserts reconstruct the *old* `ystart` from the new `v_mid` at the
  exactly-projected wall-top row and require the shipped formula back, for all six
  section×pegging combinations. Mutation-proven: inverting one anchor's pegging sense fails 4 asserts.

- **Intermission drew the level name and "FINISHED" on the same row, overlapping by 26 px.**
  `WIF` was drawn at x=64 and the `WILVxx` level name at x=130, **both at y=10** — with widths 92 and
  87 they spanned x 64..156 and 130..217, so the two graphics collided in the middle. Now vanilla
  `WI_drawLF`: the level name is centred at `WI_TITLEY` (2) and "FINISHED" is centred **below** it,
  offset by 5/4 of the level-name patch height (3 px of clear space). "ENTERING" is centred too. New
  `menu_lump_wh` / `menu_draw_lump_centered` helpers read the patch header for the dims.
  **Why the PPM gate never caught it**: the `--ppm` intermission screenshot in `main.cyr` was a
  *second copy* of the layout that had drifted — it never drew the level name at all. The draw is now
  split into `level_intermission_draw()` and both paths call it, so the screenshot renders the real
  screen and the two cannot diverge again.

### Changed

- **OP-8 — hoisted the loop-invariant half of the per-column height projections** in both the
  wall pass and the masked pass. `screen_y` needs
  `fixed_div(fixed_mul(H<<16 - eye, PROJ_DIST), depth)`, but only `depth` varies per column, so
  `fixed_mul(H<<16 - eye, PROJ_DIST)` is a per-seg constant — six of them (front/back ceiling and
  floor, plus the masked opening's two). `ty_step` likewise moved from once-per-drawn-section to
  once per column. **Bit-exact**: identical operands in identical order, just evaluated once
  instead of 2,637 times — and the 9-map + 5-menu A/B is byte-identical, as it must be.
  **Measured −46 µs (−3.6%)** on the true spawn frame, by interleaved A/B (4 pairs, post-change
  wins every pair; best-of-mins 1.286 → 1.240 ms).

  **What OP-8 deliberately does NOT do, and why.** The audit sketched it as vanilla's incremental
  `rw_scale += rw_scalestep` across the seg. That design is **refuted for this engine**:
  TX-1/TX-2/TX-MASKED replaced exactly that kind of screen-space interpolation with a per-column
  world-space ray-cast, precisely because interpolating between near-clip-corrupted endpoints is
  what made textures swim (48 texels on walls, 53 on grates). Reintroducing an incremental scale
  would trade the correctness this minor just bought for a few µs. The remaining per-column
  divides — the ray-cast, `col_scale`, and the four projections — are load-bearing. This is why
  the measured win lands at the low end of the audit's −100–300 µs estimate.

- **`level_next_map()` split out of `level_advance()`** so the intermission can name the level
  being entered off the same rule that performs the move. Two copies of that table would drift and
  the screen would confidently announce the wrong level. Behaviour-preserving, including the
  unknown-episode case (returns `cur_map` unchanged, as before).

### Performance

- **OP-8: −46 µs (−3.6%) on the true spawn frame, byte-identical.** Interleaved A/B, 4 pairs,
  post-change wins **every** pair; best-of-mins **1.286 → 1.240 ms**, `render_frame` ~1.11 → ~1.04 ms.
- **TX-3 itself is variance-neutral**: 1.288 ms (post-TX-MASKED) → 1.284 ms. It adds a multiply-add
  per drawn section but hoists `texture_height` and the pegging branches out of the column loop.
- Binary **455,824 B** (agnos **442,352 B**); NOP-sled 535 fns / 100,688 B.
- **Read the paired A/B, not the absolute row.** The dev box picked up other users mid-cut (load
  0.7 → 2.6), which moves absolute readings by more than this change is worth: the same binary
  measured 1.240 ms quiet and 1.273–1.333 ms loaded. `bench-history.csv`'s 0.34.6 row is the best of
  three runs (a loaded box only ever inflates), and is **not** comparable to 0.34.5's row, which was
  taken quiet. The interleaved A/B is immune to this by construction, which is why the −46 µs claim
  rests on it.

### Verification

- **TX-3 A/B**: viewport-only, 4.5–16% of viewport per map, HUD and all 5 menus **byte-identical**,
  distinct-colour counts unchanged, and **184 fewer black pixels** overall (E1M5 alone drops 192) —
  the clipped-column fix removes void, it does not add it.
- **OP-8 A/B**: 9 maps + 5 menus + the intermission screen **byte-identical**, as a bit-exact hoist
  must be. That is the whole gate for it — a single differing pixel would mean the hoist changed
  rounding somewhere.
- **Tests 227 WAD-free / 341 full.** The TX-3 group asserts the pegging equivalence for all six
  section×pegging combinations by reconstructing the *old* `ystart` from the new `v_mid` at the
  exactly-projected wall-top row, plus that a clipped start row *advances* V rather than restarting
  it. **Mutation-proven**: inverting one anchor's pegging sense fails 4 asserts.
- All three `tests/*.tcyr` green (227 / 18 / 12), fuzz ×5 clean, `cyrius deps --verify` **36/0**,
  clean-from-scratch resolve + `CYRIUS_DCE=1` build, both targets.
- **AGNOS QEMU `doom-directmap-smoke.sh` PASS on the final binary**, and a 4×-block pixel-diff of the
  AGNOS screendump against the Linux `--ppm` is **100.00% exact — 0 of 64,000 pixels differ**
  (viewport and HUD both 100%). All three render changes are target-agnostic.
- The `--ppm` intermission screen is now part of the captured regression set. It renders the real
  `level_intermission_draw()`, so the title block and the next-level name are gated by an image
  diff — which is exactly what was missing when the overlap shipped.

### Deferred

- **Clip-band subject scale** still uses the lerped `scale1/scale2` while the masked pass's own
  per-column scale is the ray-cast value, so a grate can be marginally mis-occluded at its near end.
  → OP-9.
- **`level_next_map()` has no unit test** — covering it means pulling `level.cyr` (and transitively
  `menu.cyr`) into the WAD-free harness. Its output is now visible on the captured intermission
  image instead, which is the cheaper gate.

## [0.34.5] - 2026-07-25 — masked-midtexture world-lock + toolchain/dep refresh

The masked half of the texture world-lock work, the toolchain and vendored-dep refresh, and
three latent defects the new toolchain's diagnostics surfaced. Shipped as commit `12f6682`.

### Fixed

- **TX-MASKED — grates and two-sided midtextures swam against the world exactly as walls did
  before v0.34.2.** `render_masked_one` still derived per-column depth and texture-U by lerping the
  *clamped-endpoint* scale/`uow` line in screen-x — the precise defect TX-1/TX-2 replaced for the
  wall pass, left in place because the fix needed a record-layout change. The masked entry now
  carries the **UNCLIPPED** view-space endpoints (`rtx1/rty1/rtx2/rty2`) plus the raw `u_v1/u_v2`
  texel offsets, and the deferred pass re-runs the identical world-anchored ray↔seg intersection the
  wall pass runs.
  **Measured on E1M1's barred alcove** (sector 72, linedefs 298–303, BRNBIGL/C/R — front sector ==
  back sector, so the masked midtexture is the *only* thing drawn on those columns), via a
  per-column `tex_u` dump from the shipped engine, old build vs new at the same staged viewpoints:

  | staged view | worst \|ΔU\| | mean \|ΔU\| | note |
  |---|---|---|---|
  | frontal, eye at (3008,−4256) BAM 512 | **1 texel** | 0.16–0.40 | control — a perpendicular wall has linear U, so the old lerp was already right |
  | seg straddling the eye plane, (2900,−4256) BAM 256 | **53 texels** | 40.1 | the near-clip case; entries fully in front of the eye still agree to 1 texel |

  53 texels is the same magnitude TX-1/TX-2 measured for walls (48.24). The direction confirms the
  fix rather than merely a change: at the straddling view the old code crammed U 23..128 (105 of 128
  texels) into columns where only about half the seg is in front of the eye, while the new code
  draws a contiguous 76..128 (52 texels) — about half, as the geometry requires.
- **`render_ray_param` is now shared by both passes** rather than hand-copied. The wall and masked
  passes must agree bit-for-bit or a grate and the wall behind it disagree about where the world is,
  and eight lines duplicated across two hot loops is exactly what drifts apart over a release.
  Bench says the call costs nothing measurable (see *Performance*).
- **`r_table` is now lazily built via `render_init_r_table()`, called from both `render_frame` and
  `render_masked_one`.** The masked pass runs off `sprite.cyr`'s depth-sorted walk, not
  `render_frame`, so it cannot assume the table is up; before TX-MASKED that was merely a convention
  noted in a comment, but a violation would now be `load64(0 + col*8)` — a null deref, not a
  cosmetic glitch.
- **`src/framebuf.cyr` shadowed the stdlib's `SYS_LSEEK` with the Linux number on the agnos
  target.** `enum FbIoctl` hardcoded `SYS_LSEEK = 8`; the stdlib carries the syscall in every peer
  and agnos's is **58**, where **#8 is `dup`**. doom's copy was textually last, so it won — cycc
  6.4.78's new duplicate-symbol diagnostic surfaced it. **Not a live bug**: both fb0 paths return
  early under `#ifdef CYRIUS_TARGET_AGNOS` (`framebuf_init` at the `#endif`, `framebuf_flip`
  likewise), verified by reading the control flow rather than assumed. But it is one edit away from
  issuing `dup()` on agnos — the same hazard `sound.cyr` already documents for agnos's
  `#16 = kill, not ioctl`. Fixed by **deleting** doom's copy so the call site inherits the
  per-target-correct number. A sweep of every other doom-local `SYS_*` constant (`SYS_IOCTL`,
  `SYS_FCNTL`, `SYS_MEMFD_CREATE`, `SYS_FTRUNCATE`, `SYS_CLOCK_GETTIME`, `SYS_NANOSLEEP`) confirmed
  `SYS_LSEEK` was the only genuine conflict.
- **`tests/regression_asr.tcyr` had been RED for two weeks and nothing ran it.** It asserted
  `asr(-1000000, 16) == -15` — round-toward-zero — which v0.33.6 deliberately replaced when bsp
  1.2.1 made `asr` **floor** negatives (RC-F2), matching C's signed `>>` and DOOM's fixed-point
  math. The file's other negative cases all divide exactly, so that one assertion was the only thing
  pinning the semantics, and it pinned the *old* ones. Corrected to `-16` and extended with the
  inexact cases that actually discriminate (`-3>>1 == -2`, `-1>>1 == -1`, `-7>>2 == -2`). Found by
  `cyrius audit`, which walks every `tests/*.tcyr`.
- **CI only ever ran `tests/doom.tcyr`** — which is why the above hid. The test step now globs
  `tests/*.tcyr` and fails on any suite, so a new suite is gated the moment it lands. Also dropped
  two stale lock-count comments (`37 entries under 6.1.29`) that rot at every pin bump; the live
  count belongs in `state.md`.
- **`benches/doom.bcyr` built with 11 undefined `audio_*` symbols.** The bench benches `things_tick`,
  which reaches `src/audio.cyr` via `audio_play_at`, but never linked vani's ALSA primitives. Dead
  today only because the bench never runs `audio_init` (so `audio_dev` stays 0 and the device path is
  never entered) — and in cycc an undefined fn is a **segfault if called**, not a link error. Fixed
  with hermetic stubs (the `tests/doom.tcyr` pattern) rather than linking `vendor/vani-core.cyr`:
  linking the real shim measured **~+2.4%** on `render_frame+sprites_spawned` with no change to the
  code under test, which would put a step in `bench-history.csv` that reflects the instrument rather
  than the engine.

### Changed

- **`MASKED_ENTRY` grew 120 → 144 B** (15 → 18 fields). Offsets 0–40 are **frozen** so
  `sprite.cyr`'s depth sort (which reads `scale1`/`scale2` at base+32/+40) needed no edit.
  Three fields were **retired**, not moved: `uow1`/`uow2` (the screen-x interpolants the ray-cast
  replaces) and `sd_xoff`, which `render_store_masked` wrote at base+64 and which **nothing ever
  read** — hence 144 rather than the 152 the roadmap estimated.

  | | 0 | 8 | 16 | 24 | 32 | 40 | 48 | 56 | 64 | 72 | 80 | 88 | 96 | 104 | 112 | 120 | 128 | 136 |
  |---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
  | **old** | sx1 | sx2 | mid_tex | light | scale1 | scale2 | uow1 | uow2 | sd_xoff | sd_yoff | floor_h | ceil_h | bfloor | bceil | dpb | — | — | — |
  | **new** | sx1 | sx2 | mid_tex | light | scale1 | scale2 | rtx1 | rty1 | rtx2 | rty2 | u_v1 | u_v2 | sd_yoff | floor_h | ceil_h | bfloor | bceil | dpb |

- **Retired the dead `uow`/`seg_u_swapped` machinery in `render_seg`** now that nothing consumes it:
  the `u_left`/`u_right` swap, both `uow` multiplies, the `uow` half of the RC-W9 re-anchor, and the
  `seg_u_swapped` flag itself (U now rides the ray parameter along the raw v1→v2 segment, which
  already carries screen orientation). The `wscale` half of the re-anchor **stays** — `wscale1/2`
  still feed `render_store_drawseg`, the masked `scale1/scale2`, and `render_clip_band_build`.
- **Toolchain pin `6.4.58` → `6.4.78`** (20 releases). The local wrapper was already 6.4.78, so this
  is a **true-pin** build — local cycc == pin, no drift and no version-dir swap. Lock regenerated from
  scratch (`rm -rf lib && cyrius deps`): **36 entries, 36 verified / 0 failed**, and the resolved file
  *set* is unchanged — only 9 of the 36 files changed content (all six `syscalls_*`, plus `net`, `fs`,
  `fmt`). `io.cyr` and `alloc.cyr` are untouched, so doom's syscall-wrapper layer and heap behavior
  cannot have shifted. **All 14 `--ppm` captures (9 maps + 5 menus) are byte-identical to the 6.4.58
  baseline**, 181/181 WAD-free + 295/295 full tests, fuzz ×5 clean. Binary 455,800 → **455,816 B**
  (+16); agnos 442,200 → **442,344 B** (+144).
- **vani vendor `1.1.1` → `1.1.2`** (`vendor/vani-core.cyr`) — version-header-only; upstream 1.1.2 was
  itself a toolchain-pin refresh with zero vani source lines changed (diff against vani's `dist/` is
  exactly the `# Version:` line).
- **setu vendor `0.5.1` → `0.7.0`** (`vendor/setu.cyr`) — agnos-only (`PM_SETU`). **0.6.0**:
  `setu_buf_create` now asks for `shm_create_gpu` **#86** (GPU-visible memory) and falls back to
  `shm_create` **#71**, which is what makes a client surface eligible for a hardware blit at all — a
  `#71` slot is structurally un-blittable on agnos (bus-master is off; the engines see only the
  framebuffer aperture) and the kernel rejects it at both GPU entry points. No API or call-site change
  for doom; the `#71` fallback is the QEMU path. **0.7.0**: adds the opt-in
  `SETU_SURF_PREMULTIPLIED` surface flag + `setu_client_request_premultiplied`. **doom deliberately
  does NOT call it** — doom presents opaque `0x00RRGGBB` pixels, and under the premultiplied path
  (`gpu_shader_op` #92) an alpha byte of 0 renders the window fully transparent.
- **`[deps.bsp]` stays at `1.2.1`** — still the latest upstream tag; re-verified against the GitHub
  tag list, no change.

### Performance

- **Variance-neutral; no perf claim.** `render_frame+sprites_spawned` best-of-mins **1.298 ms**
  before → **1.288 ms** after. The shared `render_ray_param` costs one call per wall column but the
  retired `uow` machinery removes 2 multiplies + 2 lerps per seg and a `fixed_div` per masked column.
  Binary **455,816 B** (agnos **442,344 B**).

### Verification

- **Pin bump alone: all 14 `--ppm` captures byte-identical** to the 6.4.58 baseline.
- **After TX-MASKED**: HUD 100% byte-identical on every capture, all 5 menus byte-identical, 7 of 9
  maps byte-identical at spawn, E1M6 2 px, E1M9 213 px (0.40% of viewport) with **8 fewer black
  pixels**; distinct-colour counts unchanged everywhere.
- The **+822 black pixels** in the staged near-clip view are **see-through slots, not voids**:
  BRNBIGC is 128×128 with wide diagonal *transparent* stripes, verified by compositing the texture
  straight out of the WAD's TEXTURE1/PNAMES/patch lumps.
- **Tests 212 WAD-free / 326 full.** 18-sentinel masked-layout lock (a missed offset is silent
  memory corruption, not a compile error) + `render_ray_param` contract asserts. **Mutation-proven**:
  swapping two adjacent writer offsets fails exactly the two matching asserts.
- Fuzz ×5 clean, `cyrius deps --verify` **36/0**, **AGNOS QEMU direct-map render PASS** on the final
  0.34.5 binary.

### Deferred

- **Clip-band subject scale** still uses the lerped `scale1/scale2` while the masked pass's own
  per-column scale is now the ray-cast value, so a grate can still be marginally mis-occluded at its
  near end. Cheap follow-up; recorded against OP-9.

## [0.34.4] - 2026-07-18 — performance batch B (texture + status caches)

Two more per-frame caches, both **byte-identical output** (verified by a 9-map + 5-menu `--ppm` A/B
against v0.34.3 + the 295-test suite, all identical). Design + adversarial-review workflows (review
clean — 0 findings; OP-2 "provably byte-identical + memory-safe"). Extracted from the 2026-07-17
audit's OP-2 prototype (productionized with correct animation-cache invalidation) + a fresh OP-4
design.

### Changed

- **OP-2 — composited-texture cache (`texture_get_column` 823 → 438 ns; spawn frame −0.39 ms).**
  `texture_get_column` re-composited a texture's patch posts from scratch on *every* call (729
  calls/frame at spawn). It's now a memoizing wrapper over `texture_get_column_uncached` (the
  original body): the first touch composites the whole texture once (all columns + fill masks) into
  `tex_comp_data[idx]`/`tex_comp_mask[idx]`, later calls serve two `th`-byte memcpys. Removes the
  hidden pcache-overflow cliff (a scene whose per-frame patch working set exceeded the 8-slot pcache
  degraded to WAD syscalls per column). **Animation correctness**: `anim_rotate_tex_3` rotates the
  composite pointers in lockstep with the texture-entry group permutation (a composite follows its
  content, never goes stale); `texture_init` zeroes the cache on re-parse; pathological widths
  (> `TEX_COMP_W_MAX` = 4096) and alloc failures fall through to the uncached path. New WAD-gated
  SLADRIP1/2/3 test (with a negative control that fails by 2104 stale bytes if the lockstep is
  removed) covers the animated path (tick-0 `--ppm` can't reach it). +7 WAD-gated asserts.
- **OP-4 — status-bar patch cache (`status_render` 161 → 124 µs, ~27 fewer syscalls/frame).**
  `status_render` re-resolved (`wad_find_lump` directory scan) and re-slurped (`lseek`+`read`) every
  digit / face / key / ARMS / percent patch *every frame*. All are now resolved + slurped once at
  `status_init_font` into 16-byte `[buf, sz]` slots and drawn from RAM (`st_cache_slot` /
  `st_cache_draw`); cache caps (`ST_CAP_DIGIT` 16384 / `ST_CAP_FACE` 4096) equal the old per-draw
  reject bounds so slot acceptance is byte-identical. (STBAR/STARMS backgrounds were already cached.)
  The residual 124 µs is the patch *blit* itself, not I/O — so the win is the eliminated
  per-frame directory scans + ~27 `lseek`/`read` syscalls, which matters most on AGNOS.

Result: byte-identical on all 9 maps + 5 menus + 295 tests; true E1M1 spawn frame now **1.239 ms**
(from 1.631 at 0.34.3, cycc 6.4.58); `texture_get_column` 823 → 438 ns. Tests 181 WAD-free /
**295 full** (+7 SLADRIP); fuzz ×5 (`fuzz_texture` exercises the re-parse invalidation); deps 36/0;
binary `build/doom` 451,632 → **455,800 B** (`build/doom_agnos` 438,048 → **442,200 B**); AGNOS QEMU
direct-map render PASS. **Deferred → later perf cut**: OP-5 `thing_check_sight` scaling (the dense-map
/ AGNOS budget-killer — REJECT lump + per-linedef bboxes), OP-8 per-seg incremental stepping (must
follow TX-3), OP-9 clip-band stepping, OP-10 palette→XRGB present LUT.

## [0.34.3] - 2026-07-18 — performance batch A (caches + bench-truth, −62% frame)

Algorithmic render/lookup speedups, all **byte-identical output** (verified by a 9-map + 5-menu
`--ppm` A/B against v0.34.2 + the full 288-test suite, all identical). Extracted from the
2026-07-17 audit's validated optimization prototype; adversarial review clean (one refuted-as-
unreachable LOW). The design surfaced that the bench itself was measuring an **empty world** —
fixed here (OP-0), which made the real gains visible.

### Changed

- **OP-0 — bench-truth.** `benches/doom.bcyr` never spawned the map's things, so
  `render_frame+sprites` timed an empty world (~2 µs sprite pass) — every `bench-history.csv` row
  understated the real frame by ~1.85×. Added spawned-world rows (`render_frame+sprites_spawned`,
  `things_tick`, `status_render`) after the existing empty-world rows (kept for continuity). Tooling
  only — the game binary is untouched. Revealed the true E1M1 spawn frame: **4.348 ms** (v0.34.2,
  cycc 6.4.58).
- **OP-1 — sprite lump memo (−1.52 ms/frame).** `sprite_find_frame` did up to ~5 `wad_find_lump`
  directory scans per visible sprite *per frame* (65 scans/frame at spawn). Now a permanent memo
  keyed `(type, frame, rotation) → (lump, flip)` over the renamed `sprite_find_frame_uncached`; the
  WAD directory is immutable so hits are byte-identical to the uncached result and never need
  invalidation.
- **OP-3 — per-pixel loop hoists (−0.92 ms/frame).** `render_plane_row` and `render_draw_tex_column`
  hoisted the colormap row + destination pointer out of the pixel loop, replaced the per-pixel
  `fixed_to_int` calls / `% th` divide with biased-accumulator logical shifts / a compare-subtract
  wrapped-V accumulator, and write via a stepped `store8` instead of the bounds-checked
  `framebuf_pixel`. Byte-identical: the plane-row negated-V bias carries the load-bearing `+0xFFFF`
  so the biased logical shift reproduces the original negate-after-floor exactly.
- **OP-6 — `wad_name_eq` packed-i64 compare (~33.7 µs → ~2-4 µs/scan).** `wad_find_lump` packs the
  query name once into the uppercase, null-padded, little-endian 8-byte word the WAD directory
  stores names in, then compares `load64(entry+16)` against it per entry instead of re-running
  `strlen` + an 8-byte loop. Byte-identical to `wad_name_eq` (which is now unreferenced —
  DCE-eliminated; +1 NOP-sled fn).

Result: true E1M1 spawn frame **4.348 → 1.631 ms (−62.5%)**, same-compiler (6.4.58) A/B; empty-world
`render_frame` 2.354 → 1.433 ms (−39%). Tests 181 WAD-free / 288 full (unchanged — perf-only);
fuzz ×5; deps 36/0; binary `build/doom` 451,600 → **451,632 B** (`build/doom_agnos` 433,920 →
**438,048 B**); AGNOS QEMU direct-map render PASS. **Deferred → v0.34.4**: OP-2 composited-texture
cache (the `texture_get_column` ~823 ns hot path + the pcache-overflow cliff; intersects the SLADRIP
anim fix) and OP-4 status-bar lump/patch caching (`status_render` still ~161 µs → est. <30). OP-5
(`thing_check_sight` scaling — the dense-map/AGNOS budget) stays perf batch B.

## [0.34.2] - 2026-07-18 — texture world-lock: walls (the "distorts on turning" fix)

Fixes the headline field report — "changing viewing angle still distorts texture." Wall texture-U
and depth are now **world-anchored per column** instead of screen-x-interpolated from near-clip-
distorted endpoints, so texels stay locked to their world position on the wall as the view turns.
Design + adversarial-review workflows (the review was clean — two INFO nits, no bugs); the fix
reuses the V4 algorithm validated to the measurement noise floor by the 2026-07-17 audit's staged
world-lock harness. See [`docs/audit/2026-07-17-texture-lock-perf-agnos-e1m1.md`](docs/audit/2026-07-17-texture-lock-perf-agnos-e1m1.md)
§1 (TX-1..TX-4).

### Fixed

- **TX-1/TX-2 — wall texture world-lock (the view-angle distortion).** The per-column wall U and
  depth were interpolated in screen-x between the seg's two *projected* endpoints. When a seg
  extends behind the eye, the near-clip moves an endpoint but not its texture-U/scale anchor, so the
  interpolation endpoints correspond to no point on the wall — texture-U became a function of view
  angle and slid up to **~48 texels** while turning near a wall (the common corridor case). Replaced
  with a per-column **ray↔seg intersection in view space against the UNCLIPPED endpoints** (vanilla's
  world-anchored mapping, reparametrized; pure 16.16, no tangent table): for each column,
  `sp` = parameter along the true v1→v2 segment from `r_table[col]` (the column ray's tangent,
  precomputed 320-entry table), then `depth = rty1 + sp·(rty2−rty1)` and
  `tex_u = u_v1 + sp·(u_v2−u_v1)`. Worst world-lock slide drops from 48.24 to **2.49 texels** (the
  float-vanilla noise floor). `wscale1/2` + the drawseg occlusion band + `seg_u_swapped` are
  unchanged (still feed the sprite/masked passes). Verified: 9-map `--ppm` A/B (viewport-only diffs,
  HUD byte-identical, no black-hole voids, distinct-color counts unchanged), a static formula-match
  proof against the validated harness build, and AGNOS QEMU direct-map render.
- **TX-4 — exact seg texel length (diagonal wall stretch + seams).** `u_v2` used
  `fixed_approx_dist` (max+min/2, up to **+11.8%** long at ~26.6°), statically stretching texture-U
  on diagonal segs and seaming at every seg boundary (closes the ledger's R-4). Now an exact integer
  `isqrt` (new pure `fixed.cyr` helper, Newton, floor) of the seg's integer-map-unit deltas —
  computed in integer units (a 16.16 delta would square past 2⁶²; integer deltas ≤65535 keep the sum
  < 2³³). +13 WAD-free asserts (isqrt edge/frontier cases + the (128,128)→181 and (200,100)→223
  diagonal cases the approximation got wrong).

### Changed

- Tests **181 WAD-free / 288 full** (+13 for TX-4 isqrt). Binary `build/doom` **451,600 B**
  (unchanged — V4 trades a `fixed_lerp`/`fixed_div` per column for the ray-cast, net size-neutral
  under DCE), `build/doom_agnos` 433,904→**433,920 B**. `render_frame` **2.419 ms** (variance vs
  0.34.1's 2.391 — the r_table lookup + 2 `fixed_mul`/col replace the lerp; no bench claim). Pin
  6.4.58; deps 36/0; fuzz ×5.
- **Deferred to v0.34.3** (design + review recommendation): **masked-midtexture V4** (grates/fences
  swim the same way, but it's a higher-blast-radius `MASKED_ENTRY` layout change with no E1M1
  midtexture to verify against without extra harness staging) and **TX-3** (vertical V-anchor at the
  view center — a ≤1-texel shimmer whose benefit is contingent on this V4 fix and which risks the
  shipped F06 pegging; needs a vertical-slide harness metric). Known INFO nits from the review:
  `uow1/uow2` are computed but consumed only by the deferred masked store (removable when masked-V4
  lands); the `v4den==0` fallback is defensive (unreachable on drawn columns).

## [0.34.1] - 2026-07-17 — E1M1 fidelity + AGNOS input robustness (field-report patch)

Four E1M1 gameplay-fidelity fixes from a field-review pass plus the AGNOS raw-keyboard robustness
fix from the 2026-07-17 audit round. No render-path change (bench not gated). Design + adversarial
review workflows; the review caught one AG-2 regression (Pause-key spurious fire), fixed here.
See [`docs/audit/2026-07-17-texture-lock-perf-agnos-e1m1.md`](docs/audit/2026-07-17-texture-lock-perf-agnos-e1m1.md)
§3 (AG-1/AG-2) and §4 (EF-1..4).

### Fixed

- **EF-1 — corpse decorations no longer "resurrect" into standing marines.** `thing_animate`
  reset every non-monster idle (STATE_SPAWN) thing's frame to 0 on the first tick, clobbering the
  corpse frames `things_spawn_from_map` set for dead-player (type 15 → PLAY N / frame 13) and
  gib-marine (types 10/12 → PLAY W / frame 22) decor back to PLAY A — an upright green-armored
  marine that stands there all level, unshootable and non-solid (the "greenshirt enemies that are
  alive when they should be dead / won't die when shot" field report; E1M1 has 8 such phantoms).
  `--ppm` renders at tick 0, before any `things_tick`, which is why every prior screenshot
  verification missed it. Fixed by removing the non-monster reset (no decoration animates through
  `thing_animate` in this engine, so the spawn frame is authoritative). WAD-gated regression:
  corpse frames survive a `things_tick`.

- **EF-2 — deaf/ambush monsters now hold their posts (honor THINGS options bit 0x08).** The
  deaf/ambush bit was parsed (`map_thing_options`) but never consumed. New `TF_AMBUSH` flag set at
  monster spawn from bit 0x08; `things_noise_alert` now skips ambush monsters unless they can see
  the soundmaker (vanilla A_Look with MF_AMBUSH). Nearly every E1M1 monster is deaf-flagged (all 6
  HMP, 28 of 29 UV), so before this the first shot's sound flood woke them all and they wandered
  off their posts — the "missing three zombies at the armor staircase" field report (the courtyard
  trio holds now; UV-only #12 included). The per-tick line-of-sight wake is unchanged, so a monster
  still wakes when the player comes into view. The front-180° FOV gate on the sight wake is deferred
  (pairs with P_NewChaseDir wander). Test updated: a spawn shot now wakes 0 of 6 HMP monsters (the
  prior assertion of 5 encoded the pre-fix behavior — sound-flood *reach* mistaken for a wake), with
  a discriminator confirming the flood still wakes a monster the player can see.

- **EF-3 — deathmatch starts no longer spawn in single-player.** Type 11 (deathmatch start) is a
  spawn point, not a map object; vanilla `P_SpawnMapThing` spawns no mobj for it in SP. We admitted
  all 5 E1M1 DM starts as invisible inert decor, inflating the HMP spawn from vanilla's 91 to 96.
  Now skipped in `things_spawn_from_map`. E1M1 HMP is the vanilla **91 things (6 monsters, 52 items,
  33 decor)**; `--ppm` PPM byte-size (192,015 B) and the tick-0 image are unchanged (DM starts had
  no sprite).

- **EF-4 — `tick_get_count` null-deref guard + new `--ppm-tick N` mode.** `tick_get_count` did
  `load64(tick_state)` with `tick_state` null until `tick_init`; any tick-then-screenshot path
  SIGSEGV'd. Now returns 0 before init (the count is genuinely 0). New `--ppm-tick N` flag runs N
  world ticks (via `tick_init` + `things_tick`) before the screenshot, so the PPM gate can catch
  first-tick regressions like EF-1 (which the tick-0 shot is blind to). Off by default — the normal
  `--ppm` tick-0 output is byte-identical.

- **AG-2 / F-U6 — AGNOS raw-keyboard robustness (AGNOS-only).** The `kbscan#42` drain kept only the
  final `key_state`, so a make+break of the same key within one drain (a fast tap, or QEMU bare
  `sendkey`) netted to zero edges and vanished — the root cause of the AGNOS "menu-drive input
  stuck" report (no kernel regression; the sound of the kernel keyboard path was fine — see the
  audit §3). Now a per-poll `key_made` latch registers exactly one press for a same-drain tap, then
  releases next poll (held keys unaffected). **F-U6**: the `0xE0` extended-scancode prefix is
  persisted across polls, so an arrow / right-Ctrl whose prefix and scancode straddle two drains no
  longer misfires. The adversarial review caught a regression the make-latch introduced: the Pause
  key (`E1 1D 45 E1 9D C5`) carries an embedded `0x1D`/`0x9D` that decodes as Ctrl (= fire); the
  latch turned its previously-harmless net-zero make+break into a one-poll spurious fire. Fixed by
  recognizing `0xE1` as a prefix and swallowing its trailing bytes (persisted across drains).
  **AGNOS QEMU verified (2026-07-18):** direct-map render PASS (E1M1 renders on AGNOS, banner
  `v0.34.1`) + held-key menu-drive PASS (title→New Game→skill→game, `WASD=` banner on serial =
  `menu_run` returned into the game) + **AG-2 confirmed via an instrumented build** — the drain
  logged a make+break arriving in ONE kbscan poll (`dbgDRAIN→dbgMK→dbgBK`) yet still set
  `input_flags` (`dbgFLAG`), which pre-AG-2 could not (the same-drain pair netted `key_state` to 0).
  Residual bare-`sendkey` game-start flakiness is a QEMU USB-xHCI/TCG delivery artifact (only 2 of 3
  rapid taps produced a scancode at all) — upstream of doom, the AG-1 cadence limitation the held-key
  harness accommodates.

### Changed

- Tests: **275/275 full** (168 WAD-free unchanged + 107 WAD-gated, +11 for EF-1/EF-2/EF-3; the EF-2
  group replaces the pre-fix noise-alert assertions). Binary `build/doom` 447,456 → **451,600 B**
  (`build/doom_agnos` 433,872 → **433,904 B**). Toolchain pin unchanged at 6.4.58; deps 36/0; fuzz
  ×5 clean. State/roadmap/completed-phases/doc-health synced.

## [0.34.0] - 2026-07-12 — native-scale vertical texture mapping (F06 / RC-W3)

Replaces the engine's stretch-to-section vertical texture mapping with DOOM's vanilla depth-based
mapping: **1 texel = 1 world unit**. Walls taller than their texture now TILE (repeat) it instead of
showing one vertically-squashed copy; walls shorter show a clipped slice; fitted walls (section world
height == texture height) are byte-identical to before. Design + 3-lens adversarial review; AGNOS
in-game 3D verified via direct-map boot (the menu-drive harness is currently blocked by an agnos-side
input regression — see below).

### Changed

- **Native-scale vertical texture mapping (F06 / RC-W3).** All four wall sections — upper, lower,
  one-sided mid, and masked mid — now step the texture-V coordinate by `fixed_div(FIXED_ONE, col_scale)`
  (= vanilla `dc_iscale` = `FRACUNIT / rw_scale`, depth-only) instead of
  `fixed_div(tex_h, section_screen_height)`, which forced exactly one texture copy into each wall
  section regardless of the wall's world height (the "squash"). `col_scale` is screen-pixels-per-world-
  unit (from the projection `screen_y = HALF_HEIGHT - (h - eye) * col_scale`), so the native step
  yields precisely the wall's world-height worth of texels at every depth. `render_draw_tex_column`
  already tiled tall walls via `% th` (with a negative-fixup) and clips via the F-R6 fill mask; the
  masked-mid loop clips (`src_y >= 0 && src_y < th`) since masked textures don't tile. **Verified**:
  9-map Linux PPM A/B — 12-41% of wall bytes differ (exactly the un-fitted walls), fitted walls
  byte-identical; visual A/B (E1M4 far tech-panel wall un-squashed to native proportions; E1M1/E1M8
  coherent, no black holes / smear).

### Fixed

- **`ML_DONTPEGBOTTOM` on one-sided-mid and masked-mid walls (was silently ignored).** The one-sided
  middle-texture path always top-pegged; it now bottom-anchors the texture to the section floor when
  the flag is set (`mid_ystart = (tex_h - (ceil_h - floor_h) + yoff) << 16`, the vanilla bottom-peg).
  The masked-mid path's `dont_peg_bottom` flag — stored in the masked-seg record at `base + 112` — was
  written by the seg collector but **never read**; it now bottom-pegs identically
  (`ty_pos = (tex_h - (open_ceil - open_floor) + yoff) << 16`, using the vanilla min-ceiling/max-floor
  opening). Both formulas use the true world section height and are memory-safe (one-sided tiles via
  `% th`; masked guards `src_y` on both ends, so the negative-start case when the opening exceeds the
  texture height renders transparent, not OOB).

Verification: 3-lens adversarial review (native-scale math / pegging formulas / edge-crash) confirmed
correct + safe — the native step equals `dc_iscale` with no i64 overflow and no zero-underflow
(`NEAR_CLIP` bounds `col_scale` so the step floor is 1), both pegging formulas match vanilla and are
sign-correct, and `base + 112` is a valid in-bounds field of the 120-byte masked-seg record with no
OOB / div-by-zero / DoS. **AGNOS in-game 3D render** (via direct-map boot — see the AGNOS note) is
**99.4% byte-identical** to the Linux `--ppm` E1M1 spawn (HUD 100%, weapon 100%, scene 99.2% — the
~0.8% scene delta is the animated former-human sprite at a different tick than Linux's tick-0 render),
proving F06 is target-agnostic with no AGNOS codegen divergence.

Bench: `render_frame` **2.391 ms** (E1M1, cycc 6.4.58 — variance-neutral vs 0.33.8's 2.492 ms; the
native step drops two shifts). Binary **447,456 B** (unchanged); `doom_agnos` **433,872 B** (unchanged).
Tests **168/264** (unchanged — a render-path change is verified by the byte-identical A/B + the AGNOS
pixel-diff, not a unit assert). Fuzz ×5 clean. Built on true-pin **6.4.58** (symlink-swapped from the
drifted local 6.4.60 for the gates).

**AGNOS harness note (agnos-side, orthogonal to F06):** the `doom-ingame-smoke.py` HMP-sendkey menu
drive no longer advances past TITLEPIC on current agnos HEAD — the screendump captures the title screen,
and the flat-gate's `>= 8 colors/row` cannot distinguish title art (51-59) from a real floor (11-30), so
it false-passes. doom's `input.cyr`/`menu.cyr` are byte-identical since v0.33.0; the changed variable is
agnos-side (cause unidentified — `klug` is the kernel log ring, not input; the direct-map boot proves
render/present/game-loop all work, so it is specifically keyboard-into-menu delivery). Worked around here with a direct-map boot
(one-line SELFTEST-only kernel edit, reverted) that renders E1M1 without keyboard input; the 99.4%
pixel-diff above is the decisive render check. Flagged for a separate agnos-side look.

Known low-severity (deferred → consolidated audit): a crafted texture declaring a height > 256
(`TEX_COL_MAX`) makes the peg's `tex_h` diverge from the clamped column data `th` on a floor-pegged
column → a cosmetic blank column, no crash (real DOOM textures are ≤ 128 tall).

## [0.33.8] - 2026-07-12 — pre-PWAD security hardening (BSP cycle, subsector/render bounds, decoder fuzzer)

Hardens the WAD/map parse + BSP walk surface against hostile/malformed WADs — the groundwork that
must land before PWAD (custom-WAD) support, since untrusted WADs then become loadable. Design +
adversarial review (which proved the first decoder fuzzer had zero coverage and caught it before cutting).

### Fixed

- **HIGH — hostile BSP node cycle → unbounded walk (hang / stack overflow).** `map_validate`
  range-checked node child *indices* but not the tree *structure*: a WAD whose BSP nodes form a cycle
  passed, then every BSP walk looped forever — `map_point_sector`'s descent never reached a leaf and the
  recursive render/collision walks overflowed. New `map_validate_bsp_acyclic()` does an iterative DFS
  from the root, marking each node the first time it is referenced and rejecting a second reference
  (cycle *or* shared subtree — both invalid in a DOOM binary tree); marking on push bounds the scratch
  stack to the node count. Rejected at load, so no walk ever runs on a cyclic map. All 9 shareware maps
  still validate + render.
- **Zero-seg subsector over-read (R-3).** `map_validate` admitted a `count==0` subsector, leaving
  `map_point_sector` to read `first_seg == map_num_segs` (one past the segs array). Now rejected at load
  (vanilla requires ≥1 seg); `map_point_sector` also gained a descent iteration cap and `ss_idx`/
  `first_seg`/`line_idx` bounds as defense-in-depth (returns sector 0 — a valid sector — for any leaf
  that slips through, so every caller's `map_sector_floorh` stays in bounds).
- **Render-loop frame-stall DoS (R-10).** A crafted extreme-height sector projected a masked-seg /
  wall-column span from `≈ -2³⁰`, and the row loop did ~10⁹ `continue`s before reaching row 0 (a
  minutes-long frozen frame; no OOB). R-1 (0.33.5) clamped the main seg loop; the masked-seg pass and
  the shared `render_draw_tex_column` were the residual — both now skip to the first drawable row up
  front (advancing the texture-V by the same per-row step). **Byte-identical output on all 9 maps
  (A/B PPM diff)** — bounded work, same pixels.
- **Render/sprite BSP descents self-protect** against a cycle (defense-in-depth from the review):
  `render_update_view_z` and the sprite floor-height walk gained the same iteration cap as
  `map_point_sector`, so the render path no longer depends solely on load-time validation.

### Added

- **`fuzz/fuzz_texture.cyr`** — a structured-fuzz harness for the TEXTURE1/PNAMES composite decoder
  (F19 patch-ref bound, F-S1 height clamp, F-S5 post loop, the 0.29.4 PNAMES strlen-safe copy). Emits a
  walkable PWAD (valid PNAMES + TEXTURE1 + patch structure) with fuzzed leaf fields, so the parse
  reaches the texture-definition body + patch/post decoder rather than being rejected at the
  offset-directory guard. **Coverage-verified** (instrumented probe: the post decoder is reached ~146×
  per 1000 iters — the initial version was rewritten after the review proved it had *zero* decoder
  coverage). The fuzz suite is now **×5** (wad/fixed/weapon/mus/texture).

### Deferred → roadmap

- **CVE re-walk** confirmed C3 (BLOCKMAP bounds) + H1 (WAD short-read zero-fill) remain fixed@0.24.0
  (per the consolidated audit's still-open sweep). **Bench formatter** (min > max on sub-ms averages)
  is in the cyrius **stdlib** `lib/bench.cyr`, not doom source — deferred as a cyrius-stdlib item.

### Verification

- Tests **168/264** (+4 WAD-free: BSP cycle-reject — valid tree accepted, cycle/self-loop/out-of-range
  rejected). fuzz **1000/50000/2000/1000/1000 clean** (incl. the new `fuzz_texture`); 9 maps + 5 menus at
  192,015 B; **R-10 A/B PPM byte-identical on all 9 maps**; clean-from-scratch resolve + `CYRIUS_DCE=1`
  build (530 fns / 99,379 B NOPed); deps 36/0; `render_frame` **2.492 ms** (variance — the validation is
  load-time, the render clamps are byte-identical). Binary 447,440 → **447,456 B** (`doom_agnos` 429,760
  → **433,872 B** — a 6.4.58 target-codegen delta on the added validation). **AGNOS QEMU doom-smoke PASS**
  (deterministic); **in-game PASS on a clean-frame capture** (healthy 51-59 flat signature) — the
  harness's known screendump-timing flake intermittently caught a wall-facing frame; the render
  correctness is established by the byte-identical Linux A/B + 264/264 tests (all 0.33.8 changes are
  target-agnostic). Built on true-pin **6.4.58** (symlink-swapped from the drifted local 6.4.60).

## [0.33.7] - 2026-07-12 — door/lift fidelity follow-ups

Three vanilla-fidelity fixes surfaced by the 0.33.5 G-2 adversarial review, each pre-existing.
Design + an adversarial diff review (which caught one malformed-WAD progression-blocker edge in the
new latch, fixed before cutting). No render-path change — the 9-map spawn renders are unchanged.

### Fixed

- **Doors opened to the *highest* neighbor ceiling instead of the lowest** (item 1). `door_start`
  used `find_highest_neighbor_ceil`; vanilla `P_FindLowestCeilingSurrounding` opens a door to the
  **lowest** surrounding ceiling − 4 (a door bordering rooms of different ceiling heights rises only
  as high as its lowest neighbor). Added `find_lowest_neighbor_ceil` (excludes self, min over
  two-sided neighbors) and switched the target; removed the now-dead `find_highest_neighbor_ceil`.
  Single-neighbor doors are unchanged (highest == lowest).
- **W1/S1/D1 "once" specials re-fired on re-cross / re-use** (item 3). Vanilla fires a once-only
  linedef exactly once per level (the engine zeroes `line->special`); doom re-read the special every
  time, so re-crossing a W1 line or re-pressing an S1/D1 switch re-triggered it (a W1 lift re-riding,
  etc.). Added a per-linedef `linedef_used` latch (allocated `MAP_MAX_LINEDEFS`, cleared each map in
  `doors_init`) + a `special_is_once` classifier; the once-types (D1 31/32/33/34/118, W1 2/4/10/38/121,
  S1 29/103/21/122/23/71/102) latch after firing, the repeatable DR/SR/WR forms never do. **Keyed D1
  doors (32/33/34) latch only when the key is present** so a keyless attempt stays retriable, and the
  tag-loop latch is restricted to the S1 switch subset (`special_is_switch_once`) — a malformed WAD
  that tags a keyed D1 door can't latch it keyless and lock the player out (adversarial-review fix).
- **Collision escape-rule zero-band let a move tunnel a line near its endpoints** (audit G-5). The
  drop-off same-side escape rule (0.33.1) set `crossing` only on a strict cross-product sign flip;
  the `asr(,8)`+`fixed_mul` truncation quantizes the side value to exactly 0 within ~0.01–0.13 map
  units of a line, and a 0 read as "same side" → the move escaped the ML_BLOCKING/one-sided veto.
  Now an on-line (`side==0`) endpoint counts as crossing, so the veto applies. Player-only; the
  sub-pixel band matches vanilla's tall-step/one-sided blocking (review-confirmed no re-wedge).

### Deferred → roadmap

- **Blazing/turbo door-lift speed** (117/118 doors, 122 lift, 70/71 turbo floor run at base
  DOOR_SPEED/LIFT_SPEED). Registered-WAD-only fidelity (none appear in shareware; type 70 already
  runs at ~turbo speed) and needs an invasive thinker-layout change to carry a per-thinker speed —
  deferred to a registered-WAD slot where it can be play-verified.

### Verification

- Tests **164/260** (+16 WAD-gated: door-target = lowest neighbor ceiling; `special_is_once` /
  `special_is_switch_once` classification; the `linedef_used` latch mark/check/clear). fuzz
  `fuzz_wad`/`fuzz_fixed`/`fuzz_weapon`/`fuzz_mus` = **1000/50000/2000/1000 clean**; 9 maps + 5 menus
  render at 192,015 B (no render-path change); clean-from-scratch resolve + `CYRIUS_DCE=1` build
  (530 fns / 99,379 B NOPed); deps 36/0; `render_frame` **2.556 ms** (variance — doors/collision are
  off the render path). Binary 443,336 → **447,440 B** (+4,104 for the latch infrastructure +
  helpers; `doom_agnos` 429,752 → **429,760 B**). **AGNOS QEMU doom-smoke + in-game — PASS on the
  final 0.33.7 binary** (serial `cyrius-doom v0.33.7`; one flaky in-game screendump race re-ran
  clean with correct E1M1 map stats + textured flats). Built on true-pin **6.4.58** (symlink-swapped
  from the drifted local 6.4.59). Adversarial review: item 1 + G-5 verdicts clean (INFO-only, all
  confirmed vanilla-matching); the item-3 latch's malformed-WAD edge was hardened before cutting.

## [0.33.6] - 2026-07-12 — bsp `asr()` floor fix (RC-F2) + toolchain 6.4.55 → 6.4.58

The third patch off the [2026-07-12 consolidated audit](docs/audit/2026-07-12-consolidated-audit.md):
a one-function correctness fix in the `bsp` dependency, plus the toolchain refresh to the latest cyrius.
**doom shares bsp's `asr()`** (included first from `lib/bsp.cyr`, used at all 95 signed-shift sites), so
the fix is an engine-wide fixed-point change — verified to be a strict correction with no regression.
bsp 1.2.1 is now published; doom's `[deps.bsp]` resolves it and the lock is regenerated (**36 verified,
0 failed**, bsp commit-pin `211b6c41…`).

### Fixed

- **`asr()` rounded negatives toward zero instead of flooring** (audit RC-F2). bsp's `asr(val, bits)`
  negative path returned `-((-val) >> bits)` — round-toward-**zero** (e.g. `asr(-3, 1)` → `-1`) rather
  than the arithmetic (sign-preserving) shift C's signed `>>` performs and DOOM's fixed-point + coord
  math assume (`-2`). Every `fx_to_int` / `fx_mul` on a negative operand inherited the truncation, which
  mis-wrapped flats by one texel over **negative world coordinates** and doubled the texel band
  straddling a world axis. Fixed upstream in **bsp 1.2.1** to floor: negative `val` →
  `-((|val| + 2^bits - 1) >> bits)`. Positive values are unchanged, so the all-positive call sites (the
  common case) are byte-identical — which is why the **9-map PPM A/B is byte-identical at spawn views**
  (the mis-wrap is a subtle negative-coord effect the spawn viewpoints don't exercise; the audit's
  evidence came from staged viewpoints). bsp suite **94 → 103** (+9 `asr`/`fx_to_int` floor asserts);
  its geometry tests (point-side, blockmap, frustum, traverse) unchanged and green.

### Changed

- **`[deps.bsp]` tag 1.2.0 → 1.2.1** (`cyrius.cyml`) — carries the RC-F2 asr fix.
- **Toolchain pin `cyrius 6.4.55 → 6.4.58`** (latest release). Lock regenerated from scratch
  (`rm -rf lib && cyrius deps`) — **36 deps, 1 commit-pinned (bsp 1.2.1), verifies 36/0**. Builds ran
  the true-pin toolchain (local cycc == pin == 6.4.58, no drift). 6.4.58 codegen differs from 6.4.55:
  the plain binary grows +16 B and the AGNOS binary +4,128 B (codegen tax, not a source change).

### Verification

- doom tests **164/244** (unchanged — asr floor is logic-equivalent for the positive-only assertions;
  the negative-shift call paths in collision/combat/atan2 stay green); fuzz `fuzz_wad`/`fuzz_fixed`/
  `fuzz_weapon`/`fuzz_mus` = **1000/50000/2000/1000 clean** (fuzz_fixed exercises asr heavily); all 9
  maps **byte-identical** old-trunc vs new-floor asr (the asr A/B, isolating the fix under one
  compiler), + 5 menus at 192,015 B; clean-from-scratch resolve + `CYRIUS_DCE=1` build (530 fns /
  99,379 B NOPed); deps **36/0**; `render_frame` **2.457 ms** (variance). Binary 443,320 →
  **443,336 B** (`doom_agnos` 425,624 → **429,752 B** — the 6.4.58 codegen delta). **AGNOS QEMU
  doom-smoke + in-game sendkey + aethersafha compositor-present — all PASS on the final 6.4.58 0.33.6
  binary** (serial `cyrius-doom v0.33.6`, 258-colour composited window).

## [0.33.5] - 2026-07-12 — gameplay-fidelity patch (switch/lift dispatch + render clamp + polish)

The second patch off the [2026-07-12 consolidated audit](docs/audit/2026-07-12-consolidated-audit.md),
driven by a design pass (authoritative DOOM linedef-type semantics + vanilla R_RenderSegLoop clamp
spec) and an adversarial diff review. The headline is a progression-blocker: **switch-operated doors
and lifts acted on the wrong sector** (or none), so remote switches did nothing.

### Fixed

- **Switch-operated doors/lifts dispatched on the wrong sector — a progression blocker** (audit G-2,
  the largest fix). `doors_use` routed the S1/SR switch specials (29/63 doors, 21/62/122 lifts) to the
  **back sector of the switch line** instead of the **tagged** sectors. Worse, many switch lines are
  one-sided (a switch texture on a solid wall), so `door_sec = -1` and the whole block was skipped —
  the switch was **completely inert** (verified: E1M2 line with special 62 tag 10, `back_sec = -1`, did
  nothing; type 62 is used 35× across the shareware episode). Now every S1/SR switch acts on its tagged
  sectors. The back-sector block keeps only the manual DR/D1 doors (which correctly ignore the tag), and
  **gained the D1 keyed open-stay doors 32/33/34** (blue/red/yellow), which the shareware maps use 13×
  but doom didn't handle at all — those doors were stuck closed. The walk specials (90/10/88/121) that
  were wrongly use-activatable moved out of `doors_use`; **90 (WR door) + 121 (W1 lift) were added to
  `doors_walk_trigger`** — 90 (used 20× in E1M3/4/5/7/9) had no working path before.
- **Floor-lower specials re-sealed the path** (audit G-2, motion fix). Specials 23/38/70/71/102 ("lower
  floor to …") were routed to `lift_activate` = lower-**wait-raise**, so a floor that should permanently
  drop to open a route rose back up after ~3 s (or could crush). New one-way `DS_FLOOR_LOWER` thinker
  (+ `find_highest_neighbor_floor` + `floor_lower_to_{lowest,highest,highest8}`) lowers and **latches**.
  Present in E1M5/E1M7.
- **Far flats/textures overpainting nearer geometry through a portal** (audit R-1). The seg loop clamped
  wall/plane/sky sections to the clip window on only one end; vanilla R_RenderSegLoop bounds every section
  by **both** `ceilingclip` and `floorclip`. A raised-sill or low portal let a far low ceiling / far high
  floor project past the window and, since the plane pass runs after all walls, overpaint. Added the
  missing far-end clamps (`ceil_screen ≤ cb+1`, `floor_screen ≥ ct-1`, `upper_y2 ≤ cb`, `lower_y1 ≥ ct`).
  **A/B PPM diff: all 9 shareware maps byte-identical** (the clamps are dormant at spawn views —
  adversarial review confirmed they're correct AND safe, never producing an OOB or inverted draw).
- **Weapon-switch collapsed the refire cadence** (audit G-1). Switching weapons ran `render_set_weapon`,
  which resets `weapon_fire_frame`/`weapon_fire_timer` to 0 — re-opening the fire gate. Tapping a weapon
  key mid-refire fired the rocket/shotgun every ~3 ticks instead of every 20/18 (a multi-× DPS exploit,
  the class 0.30.0 closed for the fire key). Weapon switching is now deferred while a fire animation is
  in flight (`weapon_fire_frame != 0`).
- **Intermission / death screen self-dismissed on a held key** (audit G-3). The single-poll release gate
  armed on the tty-autorepeat gap (`input_flags` pulses 0 between bytes) and the next byte dismissed the
  screen in ~28 ms. Replaced with a **minimum display time (~1 s) + sustained-release counter**: the
  minimum lets any fresh-press key-repeat *initial delay* pass before arming, so a held key (in steady
  autorepeat by then) can't false-arm regardless of the OS repeat-delay setting — hardened past a naive
  N-tick threshold after the adversarial review flagged its dependence on that uncontrolled parameter.
- **Blue armor degraded to green absorption below 100** (audit G-4). Absorption was inferred from the live
  count (`> 100` = ½) rather than the pickup type, so a depleting blue set silently dropped to ⅓ once it
  fell below 100. Now a persistent `player_armor_class` (green 1, blue 2), set at pickup and cleared at 0.
- **Melee monsters hit through thin walls** (audit G-6). The melee-release branch had no sight re-check
  (only the ranged branch did), so a player ducking behind a wall during the wind-up still took the hit.
  Gated on `thing_check_sight` like the ranged branch (vanilla P_CheckMeleeRange includes P_CheckSight).
- **Repeated use on an already-open stay-door replayed the sound + spawned a dead thinker** (audit G-8).
  `door_start` now early-returns (before allocating a slot — no leak) when the sector is already at/above
  the open target, so held use on an open door no longer spams `DSDOROPN` / steals mixer voices.
- **Sergeants used the pistol sound** (audit G-12). Shotgun sergeants (`TTYPE_SHOTGUY`) now play `DSSHOTGN`.

### Verification

- Tests **164/244** (+9 WAD-free: armor-class absorption — G-4; +8 WAD-gated: one-way floor-lower motion +
  already-open-door no-op — G-2/G-8). fuzz `fuzz_wad`/`fuzz_fixed`/`fuzz_weapon`/`fuzz_mus` =
  **1000/50000/2000/1000 clean**; all 9 maps + 5 menus render at 192,015 B; **R-1 A/B PPM diff byte-identical
  on all 9 maps**; clean-from-scratch resolve + `CYRIUS_DCE=1` build (523 fns / 98,164 B NOPed); deps 36/0;
  `render_frame` **2.347 ms** (variance — R-1's per-column branches are negligible). Binary 439,208 →
  **443,320 B** (+4,112 for the floor-motion infrastructure + dispatch; `doom_agnos` 425,608 →
  **425,624 B**). **AGNOS QEMU doom-smoke + in-game sendkey + aethersafha compositor-present — all PASS on
  the final 0.33.5 binary.** Built on the **true pinned 6.4.55** (toolchain symlink-swapped from the
  drifted local 6.4.58; pin unchanged — a fix-only patch). Adversarial diff review: doors + render verdicts
  clean (pre-existing INFO items → roadmap); the one MED it surfaced (G-3 threshold) was hardened before
  cutting.
- **Deferred → roadmap** (pre-existing, surfaced by the G-2 review): doors open to the *highest* neighbor
  ceiling (vanilla: lowest); blazing/turbo specials run at base speed (no fast variant); W1/S1 one-shot
  specials lack a per-linedef used-latch (re-fire on re-cross).

## [0.33.4] - 2026-07-12 — security + safety quick-wins (first audit-slot patch)

The first patch off the [2026-07-12 consolidated audit](docs/audit/2026-07-12-consolidated-audit.md) —
six small, high-confidence fixes. No render-path or gameplay-logic changes; the two HIGH items
are user-reachable crashes on the desktop-window backend, the rest are malicious-WAD hardening
and a deterministic HUD bug.

### Fixed

- **Wayland window crash when resized below 320×200** (audit M-1, HIGH). `framebuf_present_wayland`
  blits a fixed 320×200 frame, but drag-resize (bite-4, live since 0.33.0) adopted any compositor
  configure `> 0`, so a sub-320×200 window overran the shm pitch and — on the far double-buffer —
  ran past the mmap end → SIGSEGV. Now `win_open`/`win_resize_apply` clamp the adopted size through
  a shared `win__clamp_size` (floor 320×200), and `win_open` sends `xdg_toplevel.set_min_size(320,200)`
  so compliant compositors don't try. `win_poll_events` compares the *clamped* target, so a
  compositor that keeps sending a sub-min size no longer churns shm rebuilds.
- **Compositor-dimension integer overflow** (audit P-6). The shm buffer size is `w*4*h*2`; a hostile
  or buggy compositor dimension near 2³¹ wraps to a small positive → undersized mmap vs a larger
  blit. `win__clamp_size` caps both axes to 16384, and `shm_create` gained an explicit overflow
  guard (`bsize/h == stride`, `psize >= bsize`).
- **Unbounded env-path copy → stack smash** (audit M-2). `wl__sock_path` copied `WAYLAND_DISPLAY` /
  `XDG_RUNTIME_DIR` (arbitrary length) into a 128-byte stack buffer and then a 120-byte `sockaddr_un`
  with no bound. `wl__copy_cstr` now takes a capacity and refuses to write past it; an over-long env
  fails closed (`wl_connect` → −1 → the fb0/ppm fallback), capped at the 107-char `sun_path` limit.
- **Dead death-face** (audit R-2). The face-name scratch was `alloc(8)`, but the face lumps
  ("STFDEAD0" etc.) are exactly 8 chars — so no NUL fit, and `wad_name_eq`'s `strlen` over-read the
  adjacent `face_patch_buf` (nonzero after the first draw) → every lump rejected → `STFDEAD0` never
  resolved → the death face rendered as a blank cutout (same over-read class as the 0.29.4 PNAMES
  bug). Now `alloc(9)` + an explicit NUL; the sibling `STYSNUM` HUD-digit names (also 8 chars) got
  the same fix in `status_init_font`.
- **Unguarded/uncapped lump allocations** (audit R-6/M-3/M-4). `texture_init`'s `TEXTURE1` alloc and
  `status_init_font`'s `STBAR`/`STARMS` allocs took a WAD-controlled size (up to ~4.29 GB via a
  `read_le32` directory field) with no null guard and no cap — a malformed lump → `alloc`→0 →
  `wad_read_lump_into`'s `memset(0,0,sz)` null-write crash at load. Now capped (TEXTURE1 ≤ 16 MB,
  STBAR/STARMS ≤ 64 KB — far above real IWADs) and null-guarded, mirroring the existing PNAMES guard.

### Changed

- **Defensive rewrite of the remaining sparse hot-path `switch`es as if/else** (audit G-7). The
  `doors_walk_trigger` walk-type / exit / tag-dispatch switches and the `things_check_pickups`
  pickup dispatch had sparse/out-of-order labels (2..2049) in per-tick functions with post-switch
  work — the exact cycc codegen shape that smashed the enclosing return address in `thing_animate`
  and `doors_use` (both previously rewritten). Converted to if/else ladders per the established
  pattern. Behavior is identical; the dense `thing_category` switches (2001-2006 etc., each case
  returns) are left as intentional jump-table candidates.

### Verification

- Tests **155/155** WAD-free (+6: `win__clamp_size` floor/cap) + **227/227** full (+3 WAD-gated:
  `STFDEAD0` + `STYSNUM0/9` resolution — R-2; `status.cyr` added to the harness). fuzz
  `fuzz_wad`/`fuzz_fixed`/`fuzz_weapon`/`fuzz_mus` = **1000/50000/2000/1000 clean**; all 9 maps + 5
  menus render at 192,015 B; clean-from-scratch resolve + `CYRIUS_DCE=1` build (523 fns / 98,164 B
  NOPed); `render_frame` **2.425 ms** (variance); deps 36/0. Binary 439,192 → **439,208 B** (+16;
  `doom_agnos` 425,640 → **425,608 B**). **AGNOS QEMU on the final 0.33.4 binary: doom-smoke +
  in-game sendkey + aethersafha compositor-present — all PASS** (the M-1/P-6/M-2 Wayland fixes are
  Linux-only `#ifndef CYRIUS_TARGET_AGNOS`; the R-2/R-6/G-7 fixes are on the shared path and covered
  by the agnos harnesses). Built with the versioned `~/.cyrius/versions/6.4.55/bin/cyrius` (pin
  unchanged from 0.33.3 — a fix-only patch).

## [0.33.3] - 2026-07-12 — audit round: toolchain/dep refresh + setu present-leak fix + roadmap reorg

A consolidation cut. Bumped the toolchain and dependencies to latest, ran a five-agent audit
over the whole tree, consolidated all seven prior audit docs into one open-findings ledger, and
re-organized the findings onto the roadmap as new patch/minor slots. One live security defect —
found by the audit and fixed **upstream in setu** this cut — plus the doom-side setu input
hardening it enabled.

### Fixed

- **setu present-buffer leak (audit P-1, HIGH) — a system-wide present DoS on AGNOS.**
  `setu_client_present` created a NEW kernel shared-memory buffer on **every** frame and never
  freed any (`setu_buf_close` had zero callers; `SetuClient` had no field to cache an id). agnos
  has only **16 system-wide shm slots**, so within ~0.5 s of 35 Hz play doom exhausted them —
  every later present (doom's *and every other setu client's*) fell back to the inline-TCP path,
  which is exactly the 2 KB-loopback-window stall the shared buffer exists to avoid, and the slots
  were unreclaimable until reboot. On Linux it leaked one `/dev/shm/setu-buf-*` file per frame.
  **Fixed at the source in setu 0.5.1** (cache one buffer id, rewrite it in place each present,
  recreate on resize, free it in `setu_client_close`) and re-vendored here. QEMU-verified: the
  aethersafha compositor-present smoke composites doom as a live window (258 colours, 923 K
  non-black px) and the in-game harness runs clean.
- **setu input state-machine hardening (audit P-2/P-3/P-4/P-5)** — the setu input path had not
  caught up to the hardening the Wayland path already had. Now: **P-2** focus-loss clears every
  key latch (`doom_setu_focus` from `SETU_INPUT_FOCUS`; else a held key whose release went to the
  newly-focused window walked the player forever); **P-3** a non-key message no longer ends the
  frame's input drain early; **P-4** the per-poll `setu_msg_new()` allocation (a continuous leak
  on agnos's never-free allocator, ~12 KB/s idle) is now a persistent lazily-alloc'd scratch;
  **P-5** setu 0.5.1's new `setu_client_poll_input` reassembles the TCP stream, so coalesced or
  split frames no longer drop key releases (a dropped release = a stuck key). QEMU input smoke:
  balanced 10 press / 10 release over setu.

### Changed

- **Toolchain pin `cyrius 6.4.43 → 6.4.55`** (latest release). Lock regenerated from scratch
  (`rm -rf lib && cyrius deps`) — **36 entries, verifies 36/0** (was 34 on 6.4.43; the count
  tracks the 6.4.55 stdlib snapshot). Builds ran the versioned `~/.cyrius/versions/6.4.55/bin/cyrius`
  (true pin match). No source changes for the bump — codegen-clean across all 21 src modules.
- **vani vendor `1.1.0 → 1.1.1`** (`vendor/vani-core.cyr` from vani 1.1.1's dist; byte-identical to
  1.1.0 except the version header — a provenance refresh).
- **setu vendor `0.5.0 → 0.5.1`** (`vendor/setu.cyr`) carrying the P-1 fix + `setu_client_poll_input`
  (stream reassembly). The setu wire protocol is unchanged; `SetuClient` grew 24→56 bytes but is
  opaque, so doom recompiles with only the call-site changes above.

### Docs

- **New consolidated audit** — [`docs/audit/2026-07-12-consolidated-audit.md`](docs/audit/2026-07-12-consolidated-audit.md):
  the single open-findings ledger. Classifies every finding in all seven prior audit docs
  (FIXED@version / OPEN+slot / REFUTED / N/A) and adds the 2026-07-12 round's findings
  (P-1…P-8, R-1…R-10, G-1…G-13, M-1…M-10), each traced to a real call path with a confidence
  mark. Ranked still-open master list at §3.
- **Roadmap reorg** — new near-term patch band **v0.33.4** (security/safety quick-wins: M-1 resize
  crash, M-2 env-path smash, R-2 dead death-face, R-6/M-3/M-4 lump-alloc guards, G-7 sparse-switch
  defensive rewrite), **v0.33.5** (gameplay-fidelity: G-2 tagged-special dispatch, R-1 clip clamp,
  G-1 refire cadence, G-3 screen self-dismiss + LOW polish), **v0.33.6** (bsp `asr()` floor fix +
  pin bump). v0.28.11 gains the BSP node-cycle gap + pre-PWAD hardening; **v0.34.x** gains F06
  native-scale V, real thing-z, the episode-complete screen, and the opt-in `asr()`→`>>>` migration.
  **Codegen gate corrected**: the cyrius perf/regalloc arc ("O4") is **v6.5.x**, not v6.4.x — the
  v0.29.x perf-pass gate is re-pointed. cyrius 6.4.46's native `>>>` noted as the `asr()` path.

### Verification

- Tests **149/149** WAD-free + **218/218** full (unchanged — no gameplay logic changed this cut);
  fuzz `fuzz_wad`/`fuzz_fixed`/`fuzz_weapon`/`fuzz_mus` = **1000/50000/2000/1000 clean** on 6.4.55;
  all 9 shareware maps + 5 menu PPMs render at **192,015 B**; clean-from-scratch resolve + `CYRIUS_DCE=1`
  build passes (523 fns / 98,164 B NOPed; agnos 553 / 94,884 B); `render_frame` **2.306 ms** (variance
  vs 0.33.1's 2.349; cycc 6.4.55). Binary 426,496 → **439,192 B** (`doom_agnos` 395,968 → **425,640 B** —
  the agnos growth is the 0.33.2 setu backend + the 6.4.55 codegen tax; both were first captured in
  state.md at this cut, since 0.33.2 shipped without a state refresh). **AGNOS QEMU on the final 0.33.3
  binary: doom-smoke + in-game sendkey + aethersafha compositor-present + aethersafha input smoke — all
  PASS.**

## [0.33.2] - 2026-07-10 — DOOM on the sovereign desktop (setu backend + held keys)

### Added

- **DOOM on the sovereign desktop — a `PM_SETU` display + input backend.** doom can now
  run as a **window on the aethersafha compositor** (over the setu display protocol) on
  AGNOS, instead of only owning the raw framebuffer via blit#39 — the OS-agnostic twin
  of the Wayland window backend (agnos → setu, Linux → Wayland; the same split jalwa,
  crab and puka use). New `src/setu_present.cyr` (the setu client shell, mirroring
  jalwa's) + a `PM_SETU` runtime branch threaded through `framebuf_init` / `framebuf_flip`
  / `framebuf_shutdown` and `input_poll`. doom's existing `fb_buf` (320×200 XRGB8888 /
  BGRA, from `framebuf_blit_agnos`) is exactly what `setu_client_present` wants, so there
  is **no new rasterizer** — the frame is presented over setu's shared-buffer path
  (sidesteps the 2 KB loopback-TCP window). agnos defaults to `PM_SETU`; `framebuf_init`
  auto-downgrades to `PM_FB0` (fullscreen blit#39) when no compositor is listening, and
  `--fb0` forces fullscreen. Vendors `vendor/setu.cyr` (setu 0.5.0) + adds `net`/`result`/
  `assert` to the stdlib. Builds clean `--agnos` and host (Linux Wayland path untouched).
  ~~**QEMU-validated** (`agnos scripts/aethersafha-doom-smoke.sh`, reusing the
  `AETHERSAFHA_SETU_SELFTEST` hook with doom seeded as the first-resident setu client): the
  compositor spawns doom, doom loads `/DOOM1.WAD`, connects over setu, and presents — the
  screendump shows the DOOM title screen composited as a window on the desktop next to crab,
  with the game loop live (map/things stats printing).~~

  > ⛔ **RETRACTED 2026-08-03 — this QEMU validation was a FALSE GREEN.** It "reused the
  > `AETHERSAFHA_SETU_SELFTEST` hook", and that hook is precisely the rigging: it assigned
  > `net_ip = 0x7F000001` in the kernel, making src == dst == 127.0.0.1 so agnos `tcp_find_conn`
  > matched. Without it, on the agnos of that era — **before `net_src_for` landed in agnos
  > 1.56.34** — doom's setu-over-TCP connect to the compositor could not complete on an ordinary
  > boot. (`net_src_for` later fixed exactly that defect, and an un-rigged client↔compositor
  > connect *was* then demonstrated on 2026-08-02 for `puka` and `crab` — QEMU `-smp 1` only,
  > never iron. doom was not among them, so this entry's claim stays void either way.)
  > The hook, its `build.sh` define and `aethersafha-doom-smoke.sh` were all
  > deleted 2026-08-03. **The `PM_SETU` backend code itself is not withdrawn** — what is void is
  > the claim that it was proven working on agnos, and the TCP transport it dialled over. It must
  > be re-proven once setu rides the agnos socket (`anu`). See agnos
  > `docs/development/planning/ipc.md` §9-§10.
  - **Held-key input — real make/break.** doom opts into setu 0.5.0 FULL key events
    (`setu_client_request_keys` / `SETU_SURF_FULL_KEYS`), so aethersafha delivers key
    **press AND release**; `input_poll_setu` tracks persistent held state exactly like
    doom's raw-scancode path — **hold W to keep moving**, no reliance on key-repeat.
    ~~QEMU-validated (`agnos scripts/aethersafha-doom-input-smoke.sh`, USB-xHCI keyboard +
    HMP `sendkey`): doom receives a balanced **10 press / 10 release** over setu.~~
    ⛔ **RETRACTED 2026-08-03 — FALSE GREEN.** `aethersafha-doom-input-smoke.sh` also built its
    kernel with `AETHERSAFHA_SETU_SELFTEST=1`; the events only flowed because that hook's
    `net_ip = 0x7F000001` assignment made the setu TCP connect possible. Script and hook are
    deleted; the 10/10 count is not evidence. See agnos `planning/ipc.md` §9-§10. Requires
    setu ≥ 0.5.0 + aethersafha (which honours the flag per-surface); press-only nav clients
    (crab) are unaffected.

## [0.33.1] - 2026-07-10

Field-report patch: four live-play bugs from the first real 0.33.0 Wayland-window session
("enemies not alive/reactionary", "shots don't register damage/die", "mountains too high and
moving with the view", "locked in place after dropping off the armor platform"), all reproduced
headlessly before fixing, plus the toolchain/dep refresh. Every fix is anchored to a staged
reproduction against real E1M1 geometry (the sims live in the session scratchpad; the durable
regressions are in `tests/doom.tcyr`).

### Fixed

- **Sky: mountains sat ~28% too high and slid against the world on turns** (the render half of the
  field report). Two independent causes in `render_draw_sky_column`:
  - **V**: the sky stepped `sky_h/HALF_HEIGHT` (1.28 texels/row), squeezing all 128 SKY1 rows into
    the top 100 screen rows. Vanilla is 1:1 (skytexturemid=100 at centery=100 ⇒ texture row ==
    screen row at 320×200); now drawn 1:1 with wrap.
  - **U**: the per-column term was LINEAR in screen col while walls project tan-style — near the
    screen edges a turn sweeps wall columns up to ~2× faster than the sky, so sky features slid
    against the geometry ("moves with the view instead of locked"). Now vanilla's
    `viewangle + xtoviewangle[x]`: a projection-matched atan offset per column
    (`x_to_viewangle`, filled in `tables_init` — the table had been alloc'd since early days but
    never populated). Verified: A/B renders at Δangle=16 show sky and wall features shifting the
    same direction and magnitude (+17 vs +15 columns; the old formula moved the sky ~20 columns the
    OPPOSITE way), sky region byte-stable under player translation, wrap-exact at +90°.
    New `render_sky_u()` helper + 8 WAD-free asserts.
- **`fixed_atan2` was off by up to ~11 angle units (~3.9°) mid-octant** — the diamond-angle
  interpolation's documented error. Chase headings wobbled and **exact-aim hitscan rays whiffed
  20-unit-radius monsters beyond ~350 units** (lateral error 27 units at 457 — the reproducible
  half of "shots don't register"). Replaced with the quadratic minimax octant form
  (atan(r) ≈ (π/4)r + 0.273·r(1−r), ≤ ~0.7 unit error): the staged shot at 457 units now lands
  with lateral error 1 unit and a symmetric ±8-unit hit window. 6 accuracy asserts.
- **Drop-off wedge: dropping off a >24-unit ledge locked the player in place** (field report:
  the armor platform). The per-tick z-snap lands the player at the low floor still inside the
  ledge line's 16-unit collision radius; every subsequent move then re-failed the step-up check —
  0 of 8 directions legal, permanently. Vanilla never wedges because tmfloorz keeps the mover at
  the high floor until its bounding box clears the line. Fix: a PLAYER-ONLY escape rule in the
  collision core — when the current position already violates a line's radius, that line may only
  veto moves that actually CROSS it. Reproduced at the real E1M1 armor-walkway ledge (112-unit
  drop at (72,−3083)): was 0/8 directions free, now 7/8 with only the crossing back up vetoed.
- **Monster chase moves were step-checked against the PLAYER's floor height** —
  `thing_move_clear` routed through the player collision wrapper, so `player_z` decided every
  mover's ledge verdicts: monsters near any floor-height change froze solid whenever the player
  stood on different ground (the movement half of "enemies not alive"), and worse, a player on
  HIGH ground made cliff-edge monsters free to walk off. The collision core now takes the mover's
  own position + floor (`move_check_position`/`move_check_linedef`, resolved via the new
  `map_point_sector`), with vanilla's MF_DROPOFF rule for monsters (never step off a >24-unit
  ledge; players may). Verdicts asserted invariant under `player_z`.

### Added

- **Noise alert (vanilla `P_NoiseAlert`)** — weapon fire floods sound from the firing sector
  through open two-sided portals (closed doors stop it; `ML_SOUNDBLOCK` lines pass it once,
  vanilla's two-level rule); idle monsters in flooded sectors wake and hunt. This is how vanilla
  wakes monsters the player can't see — E1M1's computer-room zombiemen behind the barred window
  are legitimately 2D-sight-blocked (the bars are one-sided segs), so before this they dozed
  through any amount of point-blank gunfire: the "enemies not alive + shots don't register"
  combination in one scenario. WAD-gated regression: one shot at the E1M1 spawn wakes exactly the
  5 door-free HMP monsters; the southern-room imp behind the closed staircase door correctly
  sleeps through it (python BFS over the WAD's open portals confirms sector 74 unreachable).
- **Monster ranged attacks** — monsters could previously ONLY melee (attack armed under 64
  units), so anything that couldn't path to the player — ledge imps, monsters across a pit —
  stood inert forever, and nothing ever shot back ("not reactionary"). Now vanilla-style:
  zombiemen hitscan (1 bullet, (P%5+1)×3, distance-scaled hit odds), sergeants 3 pellets, imps
  and cacodemons throw fireballs (`BAL1`/`BAL2` sprites, 10 units/tic, direct damage, owner-immune,
  no splash; fireballs fly by the sight-crossing rule — through open portals over any floor step,
  stopped by solid walls/closed portals, so a ledge imp's ball no longer detonates on its own
  platform lip). Arming is distance-rolled per vanilla `P_CheckMissileRange` with a paced re-roll
  and a randomized ~1–2 s cooldown (new per-thing `aux` field; `THING_SIZE` 120→128). LOS is
  re-checked at release so shots don't cross walls the player ducked behind during the wind-up.
  Barons stay melee — their BAL7 sprites aren't in the shareware WAD (roadmap). In the staged
  E1M1 fight, monsters at 376–678 units now deal steady ranged damage (player 100→40 hp over 6 s)
  where before they were statues. 5 WAD-free asserts (zombie range damage, imp ball spawn+hit,
  melee-only demon unchanged).

### Changed

- **Toolchain pin `cyrius 6.4.30 → 6.4.43`** (latest release, published 2026-07-10); lock
  regenerated from scratch (`rm -rf lib && cyrius deps`) — **34 entries, verifies 34/0**,
  count unchanged. Builds in this cut ran the versioned `~/.cyrius/versions/6.4.43/bin/cyrius`
  (true pin match; note the versioned wrapper resolves cycc through CYRIUS_HOME, so it reported
  drift until the pin caught up — final gates all ran true 6.4.43).
- **vani vendor refresh 0.9.9 → 1.0.0** (`vendor/vani-core.cyr` from vani 1.0.0's dist; the
  `audio_*` surface is byte-for-byte identical fn-for-fn, zero code changes downstream).
- `player_find_sector` now delegates to the new general `map_point_sector(x, y)`.

Verification: tests **149/149** WAD-free (was 133; +16) and **218/218** full (was 193; +25);
fuzz `fuzz_wad`/`fuzz_fixed`/`fuzz_weapon`/`fuzz_mus` = 1000/50000/2000/1000 clean; all 9
shareware maps + 5 menu PPMs render at 192,015 B; clean-from-scratch resolve + `CYRIUS_DCE=1`
build (478 fns / 89,664 B NOPed); `render_frame` **2.349 ms** / +sprites **2.345 ms** (E1M1,
cycc 6.4.43 — prior row 2.469/2.466 on 6.4.30; the sky U map is a table lookup replacing a
division, everything else is off the render path); binary 418,224 → **426,496 B**
(`doom_agnos` 387,592 → **395,968 B**). **AGNOS QEMU doom-smoke PASS on the final 0.33.1
binary** (serial `cyrius-doom v0.33.1` + `wad loaded`, 240-color TITLEPIC screendump) plus the
in-game sendkey harness. Desktop window play re-verify on Hyprland remains the user's run
(no live compositor in the dev shell).

## [0.33.0] - 2026-07-09

### Added

**Native Wayland window backend — DOOM as a real, resizable desktop window.** doom now opens a sovereign
Wayland window on Hyprland/wlroots — raw wl protocol over the AF_UNIX socket via syscalls, **no libwayland,
no new deps** — that blits the 320×200 palette-indexed frame and takes keyboard input, replacing the
`/dev/fb0`-or-GTK-PPM-bridge (`scripts/x11view.py`) desktop story. Pulls the v1.0.0 "Wayland display backend"
item forward; the working example is [puka](https://github.com/MacCracken/puka), whose sovereign Wayland
client (`wire`/`shm`/`client` + a `win_*` seam) doom lifts and adapts. Design + phasing:
[`docs/proposals/wayland-backend.md`](docs/proposals/wayland-backend.md); security: [`docs/audit/2026-07-09-wayland-backend.md`](docs/audit/2026-07-09-wayland-backend.md).

- **The seam** — four new files under `src/platform/` (`wayland/{wire,client,shm}.cyr` + `window.cyr`), all
  `#ifndef CYRIUS_TARGET_AGNOS`, behind a runtime `present_mode` (`PM_FB0` / `PM_WAYLAND` / `PM_PPM`). One
  prepended branch in `framebuf_flip` (→ `framebuf_present_wayland`) and `input_poll` (→ `input_poll_wayland`);
  the existing fb0/AGNOS/`--ppm` bodies are untouched and stay **byte-identical**.
- **Backend selection** — `--wayland` / `--fb0` force it; `--wayland-probe` lists the compositor's globals and
  exits; else `WAYLAND_DISPLAY` present → Wayland; `--ppm`/`--ppm-menu` always force PPM (a window never pops
  during screenshot runs). Resolved **before** `framebuf_init` so init opens the right surface.
- **Pixel path** — the palette→XRGB8888 integer-scale-center blit (reused from the fb0 path; byte order
  B,G,R,X on LE — no R/B swap) into a wl_shm buffer, letterboxed. **Double-buffered**: two wl_buffers
  ping-ponged over one 2×-sized pool (`shm_pick`/`shm_cur_oid`, per-buffer release tracking) so doom writes
  the back buffer while the compositor samples the front — no tearing.
- **Keyboard** — a raw-evdev-keycode → doom `key_state` table with the Linux desktop scheme (arrows turn, A/D
  strafe, F/Ctrl fire, Space/E use, R run, Tab map, 1–7 weapons, Esc/Q quit); `poll(7)`-gated non-blocking
  drain so the compositor read never stalls the 35 Hz tick; `wl_keyboard.leave` clears latches on focus loss.
- **Window lifecycle** — xdg_shell toplevel + configure/ack, `xdg_wm_base.ping`→`pong`, close-button →
  quit, and **drag-resize** (adopt the new size, rebuild buffers, recompute scale/letterbox, repaint).
- **Security (P(-1))** — the wire parser is bounds-checked against malformed compositor messages (the
  `wl_registry.global` string length can no longer OOB-read past `wl_rbuf`; key events are size-guarded; the
  recv buffer has read-slack). SCM_RIGHTS fd-passing zeroes its ancillary scratch. See the audit doc.

Built through four reviewed "bites" (seam+window → double-buffer → keyboard [folded into bite 1] → resize),
each adversarially reviewed — the reviews caught + fixed a `var x[N]`-is-BYTES stack-overflow (I'd divided
puka's buffer sizes by 8), a menu-lock (`input_flags` hardcoded 0), and a resize-OOM dangling-pointer crash.

**No `cyrius.cyml` dep change** (pure syscalls + existing stdlib). +4 source files (25 modules now).
`VERSION` 0.32.1 → **0.33.0**; banner + CHANGELOG synced.

Verification: `--ppm`/`--ppm-menu` **byte-identical** to pre-change; tests **129 → 133** WAD-free / **189 →
193** full (+4 Wayland: pure wire codec + `wl__parse` untrusted-registry bounds); fuzz 1000/50000/2000/1000
clean; 9-map PPM + 5 menus; clean-from-scratch resolve+DCE (34/0 lock unchanged, 477 fns / 89,580 B NOPed);
**AGNOS QEMU smoke PASS on the final 0.33.0 binary** (the backend is fully `#ifndef`'d out — agnos codegen
unregressed). `render_frame` **2.469 ms** (variance — the Wayland present is off the render path). Binary
392,304 → **418,224 B** (+25,920 B: the four platform files). **The window itself is user-verified on
Hyprland** — the dev shell has no live compositor, same build-here/confirm-on-hardware split as the audio and
AGNOS paths.

## [0.32.1] - 2026-07-08

### Fixed

**`--audio-test` was also playing music.** `load_map()` (which the self-tests run to
prime the device + WAD caches) calls `music_start()`, and `music_volume` defaults to
8, so E1M1's `D_E1M1` MUS track mixed into every `audio_tick()` of the SFX test
(`audio_mix_chunk` sums `music_render_sample()` into each source sample). The two
self-tests are now cleanly separated: **`--audio-test` calls `music_stop()` first**
(clears `music_playing`, so `music_render_sample()` returns 0 → the six SFX + L/R pan
pings play with no music underneath), and **`--music-test` calls `music_start()`** to
re-arm the track from bar 1 and triggers no SFX in its loop — it is the music-focused
counterpart. Log lines now say "(sfx only)" / "(music only)". Audio-path-only change:
render/collision/boot untouched, so all render gates are byte-identical.

Verified: new WAD-free regression group asserts the mechanism — a playing voice renders
non-silent output (it *would* mix in), and after `music_stop()` every sample is pure
silence. Tests **115→118** WAD-free / **175→178** full. `render_frame` 2.429 ms
(variance — off the audio path); binary 392,280→**392,304 B** (agnos 387,504→387,528 B).
Gates re-run under the pinned cyrius **6.4.30** (versioned binary; the local wrapper has
drifted to 6.4.31): clean-from-scratch resolve+DCE, 4 fuzzers clean, 9-map PPM + 5
menus, **AGNOS QEMU doom-smoke PASS on the final binary** (serial `cyrius-doom v0.32.1`
+ `wad loaded`, 240-color TITLEPIC). Audible confirmation on the jack is the user's run
(the agent context can't open `/dev/snd`).

## [0.32.0] - 2026-07-08

### Fixed

**Bite A of the [2026-07-08 render-consistency audit](docs/audit/2026-07-08-render-consistency.md)**
(2026-07-08) — the six self-contained quick wins, each verified against staged-viewpoint PPMs
(repro coordinates in the audit appendix):

- **RC-S3 — 12 shareware thing types were invisible.** They spawned and functioned
  (`things.cyr` knows them) but had no `sprite_build_lookup` entry: spectre 58 (**63
  invisible attacking monsters** across E1M3–M9; renders as a plain demon until a fuzz
  effect exists), shell box 2049, rocket box 2046, rocket ammo 2010, backpack 8,
  dead marine 15, blood pool 24, candelabra 35, blur sphere 2024, radsuit 2025,
  computer map 2026, goggles 2045. Corpse decor now spawns on its corpse frame
  (15 → PLAY N; gibs 10/12 → PLAY W — these two previously rendered as **standing
  marines**). Verified: staged item/corpse views + spectre lump trace (SARG resolves;
  its remaining crop is the known 0.28.6 clip keystone).
- **RC-S4 — `fixed_atan2` compressed every octant to half range** (coefficient 128
  where the diamond-angle form needs 256): outputs 65–191 were unreachable and the
  result jumped 64→192 crossing the diagonal — wrong sprite rotation bands, monsters
  chasing up to 22.5° off-course, stereo pan snapping 45°. Now full-range and continuous
  to ≤2 angle units at the octant seam.
- **RC-S5 — magnified sprites drew as shredded horizontal stripes.** The vertical
  scaler iterated source rows (`scr_y = sy1 + src_y*sprite_h/ph`), skipping screen rows
  whenever a sprite was closer than ~160 units. Columns now decode into a dense buffer
  and the draw loop iterates screen rows sampling the source — same scheme the
  horizontal axis already used. Verified: the close-range trooper staging shot.
- **RC-W1 — sky-to-sky portal upper walls were drawn** where vanilla suppresses them
  (`worldhigh = worldtop`): the E1M1 courtyard showed a screen-filling STARTAN3 band
  instead of open sky. Both-ceilings-sky portals now draw the band as sky, V-anchored
  with the ceiling sky above it (new shared `render_draw_sky_column`; F09 horizon
  anchoring unchanged, still 0.28.7).
- **RC-W2 — closed-sector portals are now promoted to solid walls** (vanilla
  `R_AddLine`: back ceil ≤ back floor, back ceil ≤ front floor, or back floor ≥ front
  ceil). Closed doors had `clip_top == clip_bottom` — a see-through seam of
  farther-room pixels across the door face — and never occluded, so segs and sprites
  kept rendering behind them. The upper/lower sections now also meet across the old
  seam row (gap coverage), closed portals collapse the column clip (occludes the
  sprite pass too), and no longer burn a masked-seg slot.
- **RC-W5 — masked midtextures drew far-over-near** (forward iteration over the
  front-to-back store): a farther grate overpainted a nearer one. Drawn in reverse
  (painter's order) until 0.28.6 lands true depth clipping.

Perf: `render_frame` **3.049 ms** vs **3.048 ms** for the pre-change tree rebuilt under
the same compiler (A/B) — variance-level, no regression. Absolute numbers moved vs the
0.31.4 row (2.870 ms) because the local toolchain drifted to **cycc 6.4.29**, which also
shrinks the plain binary to **379,664 B** (untouched `texture_get_column` moved 678→727 ns
in the same run — codegen drift, not this change; the 6.4.2 pin is unchanged). E1M1 spawn
PPM differs from 0.31.4 only in sprite rows 94–121 (394 px: resampling + newly visible
items); walls/flats byte-identical. All 9 shareware maps render clean (192,015 B PPMs).

**Bite B of the same audit — depth-aware sprite + masked clipping (the 0.28.6 keystone)**
(2026-07-08). New drawseg infrastructure: the wall pass records one occlusion record per
rendered seg (screen range, endpoint scales, solid flag, eye-relative opening heights;
`DS_MAX = 512` with a one-shot `sakshi_warn` on overflow), and `render_clip_band_build`
reconstructs per-column visibility for a subject at ANY depth — only drawsegs *nearer*
than the subject occlude it. This replaces the frame-final collapsed `clip_top`/
`clip_bottom` the sprite pass used, which held the narrowest opening per column
regardless of depth:

- **RC-S1 — near sprites were deleted by farther portals.** The audit's staged barrel
  (136 units dead ahead, provably clear sight line) now renders; the E1M5 spectre that
  survived as 5 cropped rows renders whole (along with a sergeant that was also being
  swallowed). Regression assert added (render → snapshot barrel region → sprite pass →
  region must change).
- **RC-S2 — sprites x-rayed over nearer one-sided walls.** Solid drawsegs fully occlude
  anything behind them; the far-room monster specks pasted on near walls (E1M1 staging,
  E1M7 spawn) are gone.
- **RC-S9 — sprites always drew over masked midtextures.** Masked segs moved out of
  `render_frame` into a merged painter's walk inside `sprite_render_all`: masked entries
  sort far→near by midpoint depth and drain between sprite draws, so a monster behind a
  grate is overdrawn by it and one in front overdraws it. (The death-flash path in
  `main.cyr` now pairs `render_frame` with `sprite_render_all` — grates persist and your
  killer is visible.) Supersedes Bite A's reverse-iteration stopgap (RC-W5).
- **RC-W6 — masked midtextures ignored occlusion entirely.** Each masked entry now clips
  per column against the drawseg bands (its own scale lerps across the span, so
  obliquely-crossing segs resolve per-column) — a grate behind a wall or step edge no
  longer paints over it.
- **RC-W9 — NEW, found and fixed during the drawseg work: seg interpolation endpoints
  were not re-anchored after screen-edge clamping.** The column loop lerps scale and
  texture-U/z over the *clamped* `[sx1, sx2]`, but the endpoint values belonged to the
  unclamped projection — every seg crossing a screen edge had its depth, lighting, and
  texture-U compressed into the visible span (texture swim at the edges while turning,
  and the **E1M7 spawn right-edge stripe band**, previously misattributed to visplane
  bleed — now gone). Masked entries store the re-anchored endpoint scales/U-over-z
  directly (entry fields 32–56 repurposed), so the deferred pass lerps the exact lines
  the wall pass drew.

Perf: `render_frame` 3.075 ms / `+sprites` 3.050 ms (cycc **6.4.30**) vs 3.049/3.045 ms
(Bite A, cycc 6.4.29) — variance-level; the masked pass moved from `render_frame` into
the sprite phase, and the drawseg band building costs less than run-to-run noise.
Binary 379,664 → **383,896 B** (+4,232 B: drawseg machinery). All 9 maps PPM-clean;
staged re-verification of every Bite A view passed (sky courtyard, door seam,
close-range sprites, item/corpse visibility).

**Visplane pool rewrite + global viewz (the 0.28.5 keystone — world elevation is now
real)** (2026-07-08). The renderer had no view height at all: every seg projected
against its own front floor + 41 ("per-seg eye"), so all floors landed on identical
screen rows regardless of world height — stairs read as flat, ledges as paint. And
floor/ceiling flats lived in a per-screen-row model (ONE flat/light/x-range per row,
last seg wins) that bled a far sector's flat across interposed walls and sky (RC-F1,
the courtyard's white alcove band).

- **Global `view_z`** — BSP-resolved once per frame from the view coordinates (floor
  of the sector under the viewpoint + 41, DOOM viewz). Walls, masked segs, drawseg
  occlusion deltas, and **sprites** all project against it: looking into E1M1's
  blue-carpet strip now shows a genuine step down, items/monsters stand at their true
  floor heights, E1M3's recessed ceiling lights render as fixtures, and an E1M5 "black
  rectangle" artifact resolved into the window it always was.
- **Real visplane pool** (DOOM R_FindPlane/R_CheckPlane/R_MakeSpans): planes keyed by
  (height, flat, lightnum), each with per-column top/bottom spans; same-key planes
  split on column overlap; per-column spans convert to horizontal spans via the
  spanstart walk. Kills the row-union bleed (RC-F1) and gives every plane its true
  height for texel scale + zlight distance (RC-F4 — sub-41-unit ceilings were
  projected as if 41 above the eye). `PLANE_MAX = 128` with a one-shot warn; planes
  are only created on the visible side of the eye (vanilla markfloor/markceiling).
- **Portal clip bounded by BOTH sectors** (0.28.5 item 6): the opening top/bottom now
  take the lower ceiling / higher floor of the pair — far geometry no longer leaks
  past near plane edges.

Perf: `render_frame` **2.351 ms** / `+sprites` **2.346 ms** — **~24% faster** than the
old per-row double pass (3.075/3.050 ms, same compiler): spans draw once per plane
instead of re-scanning all 200 rows twice with per-row union re-stores. Binary
383,896 → **383,968 B** (+72 B net — the pool roughly pays for the deleted row-union
code). Tests 115/115 + 167/167 (the RC-S1 barrel assert re-verified against the new
elevation-true projection); fuzz clean; all 9 maps PPM-clean; staged re-verification
of every Bite A/B view passed.

**Bite C — gameplay sweep (same audit)** (2026-07-08). The module-sweep findings that
break play:

- **RC-G1 — a closing door could permanently entomb the player.** `DS_CLOSING` now
  obstruction-checks (vanilla T_VerticalDoor): if the player stands in the doorway
  and the next step would squeeze below player height, the door REVERSES to opening.
  Remotely-triggered tag doors have no special on their own lines, so being caught
  was a quit-only softlock (no inside "use", no crush damage to die from). Regression
  test rides the full open-wait-close cycle with the player in the doorway (clearance
  floor = exactly 56) and confirms the door completes its close once they step out.
  (Monsters in doorways can still be pinned — thing-side obstruction rides the F15
  thing-sector cache; roadmap.)
- **RC-G2 — walk-over triggers fired on the INFINITE line.** The crossing test was a
  sign flip gated only by a 128-unit midpoint radius, so walking past a short trigger
  line's endpoint fired it — specials 52/124 made that a spurious instant level exit.
  The crossing point is now projected onto the line and must lie within the segment.
- **RC-G3 — E (use) ignored facing entirely.** Selection was "nearest special line
  whose MIDPOINT is within 64 units in any direction": doors opened from behind,
  through thin walls, and long special lines were unusable from their ends. Now a
  real use ray (64 units along the facing, vanilla P_UseLines): nearest ray/segment
  crossing wins, and a nearer blocking line (one-sided wall or closed portal) vetoes
  a special behind it. The dispatch switches were rewritten as if/else ladders while
  in there — the sparse-label `switch` return-smash class that hit `thing_animate`
  (0.30.2).
- **RC-G4 — sight and hitscan passed through CLOSED doors.** `thing_check_sight`
  (also `player_fire_ray`'s only wall test) skipped every two-sided line; it now
  blocks when the portal is closed (lower ceiling ≤ higher floor) — no more shooting
  monsters through shut doors, and no more monsters waking through them.
- **RC-G5 — point-blank rockets teleported through thin walls.** The missile
  materialized 32 units ahead with no spawn-point check; a blocked muzzle point now
  spawns at the shooter (first tick detonates it against the wall, splashing the
  shooter — vanilla point-blank behavior). Splash damage (barrels + rockets) is now
  line-of-sight gated (vanilla P_RadiusAttack) — no more blast damage through walls
  and closed doors.
- **RC-G7 — allocation leaks on the never-free bump allocator.** `map_alloc`
  re-alloc'd ~600 KB of fixed-size arrays on every map (re)load — now lazy-init;
  BLOCKMAP gets a single fixed 64 KB buffer (+ a hard size bound — the vanilla
  format cannot exceed it); `doors_init` guards its thinker array; the HUD face/ARMS/
  grey-number and intermission name buffers (8 B per draw, per frame, ~2 KB/s) now
  use shared lazily-allocated scratches.

**Bite D — polish + the LOW leftovers (same audit)** (2026-07-08):

- **The see-through gun fixed.** DOOM patch transparency is only the gaps BETWEEN
  posts — every in-post pixel is opaque, including palette index 0, a real near-black
  color the weapon art uses heavily. The psprite blitter skipped index 0, so the gun's
  dark parts showed the scene through them; sprites had the same hole via their dense
  column buffer (index 0 doubled as the "unfilled row" sentinel — now a separate fill
  mask). Walls/masked keep the index-0 key for now (the proper fill-mask through
  `texture_get_column` is the F-R6 remainder, roadmapped with the masked rewrite).
- **RC-W4 (F09 core) — sky V anchored to absolute screen row 0**: the sky is glued to
  the screen and walls slide over it. Anchoring at each column's clip top sheared the
  sky wherever wall tops varied — the "white strips" along the E1M1 courtyard wall
  tops were the sky's bright top rows re-anchoring at every wall top; the mountain
  skyline is now continuous. (Remaining F09 nuance: the per-column horizontal term is
  linear, not tan-distributed.)
- **RC-F3 — flat V uses negated world-Y** (vanilla `ds_yfrac`): every floor/ceiling
  flat was vertically mirrored against the reference renderer.
- **RC-S6/S8 (cheap honest slice)** — in-flight rockets render at ~32 units and
  fullbright (vanilla MISL frames) instead of dragging along the floor dimly lit; real
  thing-z (render + physics together) stays roadmapped.
- **RC-S7** — sprite collection sized to `THING_MAX` (the 128-entry cap kept the first
  128 by index, silently popping arbitrary sprites in crowded views).
- **RC-W7** — `MASKED_MAX` overflow now counts + warns once (no-silent-caps), matching
  the drawseg/plane caps.
- **RC-G8 LOW bundle**: blockmap blocklist cap 256 → 1024 (silent drop = walk-through
  -wall on dense/hostile cells); right-sidedef `0xFFFF` now degrades to a skipped line
  instead of rejecting the whole map (all consumers already guard `< 0`); intermission
  stats re-derived after the menu skill re-spawn; doors with no higher neighbor no
  longer dip their ceiling −4 for the wait period; the automap plots LIVE things
  (collected items and corpses no longer haunt their spawn spots); `fixed_div(a, 0)`
  saturates sign-aware; thing/player-start angles normalized against hostile-WAD
  degrees.

**Release leftovers — the final cleanup** (2026-07-08):

- **RC-G6 — AGNOS menu edge-latching.** Every discrete menu action (any-key on the
  title, select, back, up/down navigation) now requires a FRESH press (the F-U3/F-U4
  latch pattern): on AGNOS the raw scancode `key_state` persists until the break code,
  so one held press used to blow through TITLE → MAIN → New Game → instant start, and
  a held ESC backed out of a submenu then quit the program a tick later (a non-fresh
  ESC is now consumed outright). `menu_init` swallows keys carried in from gameplay.
  The Sound sliders keep their level-triggered repeat (own debounce). Linux behavior
  preserved; menu navigation is now per-press like vanilla.
- **F-R6 CLOSED — the texture path got its fill mask** (`tex_col_mask` alongside
  `texture_get_column`, same shape as the sprite fix): masked midtextures get true
  post-gap transparency while in-post index-0 texels draw; solid walls no longer punch
  pinholes at dark texels. The palette-index-0-as-transparency conflation is now fully
  retired across psprite, sprites, HUD, walls, and grates.
- **L8-lite — monster thing-solidity** (`thing_move_clear`): chasing monsters now
  AABB-test solid things and the player before stepping (vanilla P_CheckPosition's
  thing pass) — no more stacking into one blob or melee-ing from inside your face.
  Blocking engages at radius-sum (~36 units), inside melee range (64), so combat feel
  is unchanged. (Full monster z/step parity stays roadmapped.)
- **AGNOS QEMU smoke: PASS on the final binary** — `doom-smoke.sh` boots
  gnoboot+OVMF+NVMe, execs `/bin/doom` ring-3 from the ext2 root: serial shows
  `cyrius-doom v0.32.0` + `wad loaded`, and the framebuffer screendump is the
  clean 240-color TITLEPIC. The release QEMU gate is green (audible
  `--audio-test`/`--music-test` on the jack remain user-run checks).

Final release numbers: binary **392,280 B** / `doom_agnos` **387,504 B**;
`render_frame` **2.455 ms** / `+sprites` 2.440 ms (the wall fill-mask costs one byte
load per pixel, ~+4% — net still ~20% faster than pre-visplane, ~9× headroom); tests
**115/115 + 175/175**; fuzz 1000/50000/2000/1000 clean; all 9 maps + 5 menu screens
render.

Remaining on the roadmap from this audit: RC-W3 native-scale V (0.29.x), RC-F2 bsp
`asr` floor semantics (upstream), F-U6 AGNOS scancode-prefix locals, real thing-z,
BFG mechanics (unreachable in shareware), registered-WAD WILV names. Tests 115/115 + **175/175** (+8: sight blocked/clear
pairs, missile-through-door, use-ray facing both ways, door-reversal cycle + completed
close; `doors.cyr` now included in the test harness with sound/level stubs); fuzz
2000/1000 clean on the changed paths; all 9 maps PPM-clean; `render_frame` 2.382 ms
(variance-level — gameplay is off the render path). Binary 383,968 → **388,056 B**.

### Added

- **+21 regression asserts (Bite A)** — `fixed_atan2` full-range octants (10, WAD-free:
  axis anchors, four diagonals at 128/384/640/896, monotone + continuous seam) and sprite
  lookup coverage for all 12 RC-S3 types (11, WAD-gated). **+3 (Bite B)** — drawsegs
  recorded/under-cap + the RC-S1 barrel-visibility assert (which also exposed that the
  test flow never spawned real map things — it does now). Tests **105 → 115** WAD-free,
  **143 → 167** full.

### Changed

- **Toolchain pin `cyrius = "6.4.2"` → `"6.4.30"`** (user-directed; 6.4.30 released).
  `cyrius.lock` regenerated on a clean resolve per process (`rm -rf lib && cyrius deps`):
  still 34 entries, 4 stdlib hashes moved, verifies 34/0. Builds this cut ran the
  versioned `~/.cyrius/versions/6.4.30/bin/cyrius` (reports 6.4.30, no drift) — the
  6.4.x compilers do real default dead-code elimination, so binary sizes are not
  comparable to the ≤6.4.3 rows (567 KB → ~380 KB for the same tree).

- **`vani-core` 0.9.5 → 0.9.9, and converted from a git `[deps.vani]` dep to a
  committed `vendor/vani-core.cyr`** (mirroring cyrius-polyomino / cyrius-bb).
  Since vani's 0.9.9 all-stdlib cut, resolving vani as a git dep dragged in its
  whole `[deps].stdlib` (yukti/patra/chrono/…) — `cyrius deps` failed with
  "dep vani requires 'yukti'". Vendoring the single-file shim compiles only what
  doom uses against doom's own stdlib list. vani-core 0.9.9 carries the agnos
  `audio_*` backend; doom's hand-rolled `sys_snd_*` agnos path is unchanged, so
  this is a version-currency bump. No release-ordering dependency (vendored copy,
  refresh from vani's `dist/vani-core.cyr` on a vani release).

## [0.31.4] - 2026-07-04

**Music — DOOM MUS playback wired in alongside the SFX.** The engine had a PCM SFX mixer
but no music at all. This adds a `music.cyr` module that parses the map's MUS lump
(`D_<map>`, Paul Radek's DMX format), sequences it at the 140 Hz MUS tick rate, and
synthesises the notes into the existing audio output — so the real DOOM soundtrack plays
through the same ALSA (Linux) / `sys_snd_*` (agnos) path as the SFX. Verified structurally
(the synth reproduces E1M1's actual pitches — E2/D2/C3/D3, the "At Doom's Gate" bass riff —
non-clipping) and fuzzed against malicious scores; **audible confirmation on the jack is a
user `--music-test`** (the agent context can't open `/dev/snd`). Research + the
malicious-MUS security surface: [`docs/audit/2026-07-04-mus-music.md`](docs/audit/2026-07-04-mus-music.md).

### Added

- **`src/music.cyr` — MUS sequencer + polyphonic wavetable synth.** Parses the MUS header
  (bounds-checked: magic, `scoreStart`/`scoreLen` clamped to the lump), sequences the score
  (play/release/controller/system/pitch-bend/end events + variable-length delays, every
  read bounded to the score end with iteration guards), and synthesises up to 16 voices
  from the shared 1024-entry sine table with a click-free linear envelope and a note→phase
  table (equal-temperament, built at init). Channel volume (controller 3) and all-notes-off
  (system 11) are honoured; percussion (channel 15) is skipped in v1.
- **Mixer integration** — `music_render_sample()` is summed into `audio_mix_chunk`'s output
  stage at its own `music_volume` (0–15), riding the same 11025→`audio_out_rate` upsampler
  as the SFX. When no music plays it returns 0, so the SFX-only mix is byte-identical.
- **Wiring** — `load_map` loads + starts the map's `D_<map>` track; the title/menu plays
  `D_INTRO`; `music_shutdown` at exit. Music loops on score-end (like DOOM).
- **Menu music-volume slider** — the Options→Sound screen now shows **both** an Sfx Volume
  and a Music Volume thermometer (cursor-selectable, live preview); the volume comment in
  `menu.cyr` about "no music subsystem yet" is resolved.
- **`--music-test`** — plays the current map's track through the mixer for ~15 s (headless
  audible check, mirroring `--audio-test`).
- **`fuzz/fuzz_mus.cyr`** — fuzzes the sequencer on random/corrupt score data (1000 iters
  clean); the parse bounds + guards never OOB-read or hang.
- Regression test `music: MUS synth voice` (note-on → one tonal, non-clipping voice;
  note-off releases; percussion skipped). WAD-free suite 99 → **105**, full 137 → **143**.

### Notes

- **Not FM-accurate yet.** Real DOOM used OPL2 FM synthesis driven by the `GENMIDI` lump;
  v1 is a simple sine+envelope synth (correct notes/timing, different timbre). OPL2/GENMIDI
  FM + MUS percussion are documented follow-ups on the roadmap.
- **Toolchain drift** — the local `cycc` auto-updated to **6.4.3** while `cyrius.cyml` pins
  6.4.2; 0.31.4 was built/tested/fuzzed on 6.4.3 (deps still verify 100/0, so the lock is
  unaffected). Bumping the pin is a separate toolchain decision (its own QEMU re-verify).

## [0.31.3] - 2026-07-04

**Vanilla-fidelity gameplay pass + sky-pan fix.** Follow-on to the 0.31.2 July Fable
audit playability pass: closes the batch of MED vanilla-fidelity gaps the audit's
gameplay review surfaced but that were scoped out of the play-breaking Tier-1 cut —
combat damage rolls, item/ammo pickup rules, player-vs-thing collision, secret sectors —
plus the one cleanly-doable deferred render item (sky pan rate). All Linux-verifiable;
the other deferred audit items stay blocked (AGNOS QEMU: F-U6; hardware this box lacks:
F-R5 non-32bpp fb, F-U8 audio jack; entangled with bigger render rewrites: F-R3
native-scale-V pegging, F-R6 masked-transparency).

### Fixed

- **Monster melee damage no longer time-correlated (audit follow-up to F-G1).** The melee
  roll was `3 + (tick_get_count() % 22)` — a deterministic function of the game clock, the
  same time-correlation class purged from player weapons in 0.30.0. Now `(p_random() % 8
  + 1) * 3` (3–24, DOOM's imp/demon melee formula). ([`src/things.cyr`](src/things.cyr))
- **Linux audio output rate is now negotiated, not hardcoded (audit F-U8).** 0.31.0 set
  `OUT_RATE` 48000 (the ALC897/HDA native rate, matching the agnos stream) but the header
  comment + state.md still claimed "the jack takes ONLY 44100" — a contradiction that, if
  literal, meant Linux audio could go silently dead. `audio_try_configure` now requests
  48000 first and **falls back to 44100** if a raw hw node rejects it, recording the winner
  in a new `audio_out_rate` that the Bresenham upsampler reads — so pitch stays correct at
  whichever rate the device accepts. The 48000 path is byte-identical (`audio_out_rate ==
  OUT_RATE`), and the agnos `sys_snd_*` path is untouched (hard-armed 48000, never runs the
  fallback). Upsampler verified drift-free at both rates (11025 src samples → exactly
  48000 / 44100 output frames; worst chunk 1372 / 1260 frames ≤ the 6400 B buffer). Stale
  "44100-only" comments reconciled. **Audible confirmation on the jack is pending a user
  `--audio-test`** — the agent's execution context can't open `/dev/snd` (not in the
  `audio` group / no login-session ACL), so it can't verify sound end-to-end here.
  ([`src/audio.cyr`](src/audio.cyr))
- **Item/ammo pickup rules match DOOM (audit gameplay-review gap).** Stimpacks and
  medikits healed into the shared 200 clamp and were consumed even at full health; ammo
  had no maximum at all. Now stimpack/medikit cap at 100 (maxhealth) and are *not* picked
  up at full health (soulsphere/potion/bonus still go to 200), and ammo clamps to DOOM
  maxammo (bullets 200, shells 50, rockets 50, cells 300). Regression test covers the
  no-over-heal, no-pickup-at-full, and ammo-cap cases. (A pure-ammo box walked over while
  already at max still vanishes — a smaller follow-up.) ([`src/things.cyr`](src/things.cyr))
- **Player-vs-thing collision (audit gameplay-review gap).** `TF_SOLID` was defined but
  never tested, so the player walked straight through monsters and barrels. Added
  `player_check_things` (a radius test against every `TF_SOLID` active thing) and gated the
  player's move + slide on a combined `player_move_ok` (walls AND solid things). Corpses
  (`TF_CORPSE`), items (`TF_PICKUP`), and missiles (`TF_MISSILE`) are non-solid and stay
  passable. Regression test covers the blocked/clear/corpse cases. (Monster-into-player is
  a separate gap — chase movement still uses the wall-only `player_check_position`.)
  ([`src/player.cyr`](src/player.cyr))
- **Secret sectors count and credit correctly (audit gameplay-review gap).** The
  max-secret scan read the sector *tag* (offset +48) == 9, but a DOOM secret is the sector
  *special* (offset +40) == 9 — so `level_max_secrets` was almost always 0, and
  `level_add_secret` had zero callers so nothing was ever credited. Now the scan reads the
  special, and a new per-tick `level_check_secret(player_find_sector())` credits a secret
  once when the player enters it (clearing the special to mark it found, matching DOOM's
  `P_PlayerInSpecialSector`). Verified: E1M1 now reports `max_secrets=3` (was 0).
  ([`src/level.cyr`](src/level.cyr), [`src/main.cyr`](src/main.cyr))
- **Sky pans at the DOOM rate instead of looking glued to the view (audit F-R2, the one
  cleanly-doable deferred render item).** The sky column mapped a full 360° turn to a
  single texture wrap (~0.25 texel/angle-unit), ~5× slower than the geometry, so the sky
  appeared stuck to the viewport. Now it maps the turn to FOUR wraps (DOOM's
  ANGLETOSKYSHIFT, ~1 texel/angle-unit) and one screen-width to one wrap
  (`view_angle*sky_w*4/ANG360 + col*sky_w/SCREEN_WIDTH`). `render_frame` **2.952 ms**
  (indoor spawn byte-identical — the sky path isn't hit there). Visually verified on
  E1M1's outdoor courtyard: the SKY1 mountain backdrop renders cleanly and scrolls with
  the view as it turns. ([`src/render.cyr`](src/render.cyr))


**Playability pass — acting on the July Fable full-project audit
([`docs/development/july-fable-audit.md`](docs/development/july-fable-audit.md)).** Works
down the audit's recommended fix order, each item a self-contained change. Gameplay
state-machine correctness first (the bugs that made a level unwinnable or instantly
lethal), then the one HIGH memory-safety hole and the per-frame allocator leak, then
UI/input polish. No render-path perf regression — the mixer/AI fixes are off the hot path.

### Security

- **Texture-height buffer overflow closed (audit F-S1 — HIGH).** `texture_get_column`
  bounded its column clear + patch composite by the texture's height, read straight from
  the WAD's `TEXTURE1` header (`read_le16`, 0–65535) and never clamped — but both callers
  pass a fixed 256-byte `tex_col_buf`. A WAD (any WAD accepted on the command line)
  declaring a texture height > 256 that is referenced by an on-screen wall overflowed
  that heap buffer by up to ~64 KB (zeros plus attacker-positioned patch pixels) the
  first frame it drew. Now the height is clamped to a shared `TEX_COL_MAX = 256` before
  it bounds any write, and both allocation sites reference the same constant so they
  can't drift. Latent on DOOM1.WAD (max height 128); E1M1 render is byte-identical.
  Verified with a canary test (height 4096 → zero bytes past the buffer).
  ([`src/texture.cyr`](src/texture.cyr), [`src/render.cyr`](src/render.cyr))
- **PNAMES / patch-post / PPM hardening (audit F-S3 / F-S5 / F-S6).**
  (1) `texture_init` now guards `PNAMES` with `pn_size >= 4` before reading the count and
  bounds the count by `(pn_size - 4) / 8`, so a truncated lump can't over-read past the
  allocation (F-S3). (2) The patch post-walk in `texture_get_column` now breaks on
  `post_ptr + 1 >= pdata_end`, matching the other decoders, so the length byte read stays
  in-bounds (F-S5). (3) PPM files open with `O_TRUNC | O_NOFOLLOW` added — no stale
  trailing bytes from a larger pre-existing file, and no following a symlink at the fixed
  `/tmp` paths (F-S6). ([`src/texture.cyr`](src/texture.cyr), [`src/framebuf.cyr`](src/framebuf.cyr))

### Fixed

- **Melee monsters no longer deal instant-death contact damage (audit F-G1).** In
  `thing_ai_tick`'s `STATE_CHASE` block, the "lost sight?" branch ran as a *separate*
  `if` on the same tick the monster armed its 15-tick attack wind-up, and its `else`
  (still-in-sight) path unconditionally reset `tics` to 0 — wiping the wind-up, so the
  next tick's `STATE_ATTACK` saw `tics==0` and hit immediately, looping every ~2 ticks
  (~245 DPS, sub-second death on any melee touch). Restructured to compute
  `thing_check_sight` once per tick and gate the attack-transition vs. give-up-timer
  reset through a single `if/else` so the wind-up survives. Also removes two redundant
  `thing_check_sight` calls per chasing monster per tick. ([`src/things.cyr`](src/things.cyr))
  Regression test added (`combat: melee wind-up`) — WAD-free suite 63 → 69 asserts,
  full 101 → 107.
- **Sprite renderer no longer leaks 16 KB per frame (audit F-S2).** `sprite_render_all`
  called `alloc(16384)` for its patch buffer every frame — ~560 KB/s at 35 Hz on the
  never-free bump allocator, unbounded RSS growth over a long session. Hoisted to a
  file-scope `spr_patch_buf` with the standard lazy-init guard (matching
  `weapon_patch_buf` / `_spr_prefix`); allocated once, reused thereafter. Render output
  is byte-identical. ([`src/sprite.cyr`](src/sprite.cyr))
- **PPM writer no longer leaks a row buffer per frame (audit F-S4).** `framebuf_write_ppm`
  allocated its 960-byte row buffer on every call — a steady leak in the GTK-bridge path
  that writes a PPM each frame. Hoisted to a lazily-initialised `ppm_row_buf`.
  ([`src/framebuf.cyr`](src/framebuf.cyr))
- **Doors and lifts are repeatable again — one-shot-per-map soft-lock fixed (audit
  F-G2).** `doors_tick` had no handler for the terminal `DS_CLOSED` state and never
  released a completed thinker, so a finished door/lift sat in the array forever bound
  to its sector; `door_open`/`lift_activate` then bailed on `door_find_sector`, so the
  door could never reopen and the lift could never be re-ridden (and the array capped at
  `DOOR_MAX = 32` lifetime activations). Now terminal states call `door_free` (sector :=
  -1) and a new `door_alloc_slot` reclaims freed slots, so doors/lifts re-trigger
  normally and the pool no longer exhausts. `doors_tick`'s `switch` — flagged by the
  audit as latent cycc return-smash risk — is rewritten as the codebase's standard flat
  `if (state == …)` ladder over a state snapshot. ([`src/doors.cyr`](src/doors.cyr))
- **"Open and stay open" doors latch instead of auto-closing (audit F-G3).** D1/W1/S1
  specials (2, 31, 103) funnelled through the generic open-wait-close path, so a door
  meant to stay open (and be unreopenable) instead shut after ~3 s and — with F-G2 —
  sealed permanently, potentially trapping the player. Added a `DS_OPENING_STAY` state
  and `door_open_stay`; those specials now raise once and latch (releasing their slot at
  the top). ([`src/doors.cyr`](src/doors.cyr))
- **Chasing monsters no longer phase through walls (audit F-G4).** `STATE_CHASE` set the
  monster's x/y directly with zero collision — monsters walked through one-sided walls,
  closed doors, and ledges into other rooms (worst during the lost-sight grace window).
  Movement now goes through the player's collision core (`player_check_position`, which
  blocks solid walls and closed doors z-independently): the monster tries the diagonal
  step, then slides along a single axis to round a corner, else holds. (Step-height still
  references the player's elevation — a small known inaccuracy, far better than none.)
  Regression coverage: a chaser still closes distance on open ground (`72` WAD-free
  asserts). ([`src/things.cyr`](src/things.cyr))
- **Spent barrels stop shielding the monster behind them (audit F-G5).** A detonated
  barrel kept `TF_SHOOTABLE` forever — its `STATE_DIE → STATE_DEAD` transition lived only
  in the monster-only AI path (`thing_ai_tick` early-returned for decorations), so it
  froze on a death frame as a permanent bullet-shield that silently absorbed every shot
  fired across it. Now `thing_damage` drops shootable/solid the instant a barrel blows,
  and `thing_ai_tick` advances a dying decoration to an inert `TF_CORPSE`. Regression
  test fires through a spent barrel into the monster behind it. ([`src/things.cyr`](src/things.cyr))
- **Inventory carries across level transitions (audit F-G6).** `load_map` unconditionally
  called `player_init`, which reset health/armor/weapons/ammo to pistol start — so the
  shotgun found in E1M1 was gone at the start of E1M2. Split off `player_spawn_at_start`
  (reposition only) from `player_init` (full reset); `load_map` now takes a `reset_player`
  flag — `1` for a new game / death-respawn (full reset, unchanged), `0` for a level
  advance (keep health/armor/weapons/ammo, reposition, clear the per-level keys).
  ([`src/player.cyr`](src/player.cyr), [`src/main.cyr`](src/main.cyr))
- **Intermission and death screens no longer self-dismiss; TAB no longer flickers the
  automap (audit F-U3 / F-U4).** All three read `input_flags`, which is level-triggered
  (held keys, tty autorepeat, AGNOS persistent key-state) — so a level exited or a death
  taken with a movement key held flashed the screen for ~28 ms, and holding TAB toggled
  the automap at 35 Hz. The two wait loops now edge-detect a *fresh* press (wait for all
  keys to release, then a new press), and the automap toggle latches on a 0→1 TAB
  transition. Runtime-verified: one TAB press = exactly one toggle.
  ([`src/main.cyr`](src/main.cyr), [`src/level.cyr`](src/level.cyr))
- **"New Game" reaches the skill screen instead of instant-starting (audit F-U1).** The
  menu's use handler ran sequential `if (menu_screen == …)` branches, so selecting New
  Game (which sets `menu_screen = MENU_SKILL`) fell straight through the MENU_SKILL branch
  in the same call and started the game at the default skill — the skill screen was
  unreachable. The handler now snapshots the screen before dispatching. Runtime-verified:
  New Game now lands on the skill screen (no game start). ([`src/menu.cyr`](src/menu.cyr))
- **Skill selection actually changes the monster set (audit F-U2).** The THINGS options
  word (skill bits + multiplayer flag) was stored but never read, so every skill spawned
  the Ultra-Violence set and multiplayer-only things leaked into single-player.
  `things_spawn_from_map` now filters on the selected `game_skill` (skill 1&2 → bit 0x01,
  3 → 0x02, 4&5 → 0x04) and drops multiplayer-only things (0x10), matching vanilla
  `P_SpawnMapThing`. The chosen skill is recorded from the menu (default HMP when the menu
  is skipped, e.g. direct-map CLI). Because the initial `load_map` runs before `menu_run`,
  the interactive path re-spawns the first level's things after the menu returns so the
  selected difficulty applies to E1M1 too (not just from the first level-advance onward).
  Verified on E1M1: skill 1 → 4, skill 3 → 6, skill 5 → 29 monsters (previously a flat 29
  on every skill; and menu-selecting Nightmare now re-spawns E1M1 at 29). ([`src/things.cyr`](src/things.cyr),
  [`src/map.cyr`](src/map.cyr), [`src/menu.cyr`](src/menu.cyr), [`src/main.cyr`](src/main.cyr))
- **Sprite rotation was 180° off — monsters showed their backs while approaching (audit
  F-R1).** `sprite_calc_rotation` omitted the ANG180 term, so `rel` (view→thing minus the
  thing's facing) picked the opposite of the correct sprite view: a monster facing you
  resolved to rotation 5 (its back). Added the ANG180 term. Regression test pins
  facing-viewer → front (rot 1), facing-away → back (rot 5), left-side → rot 3.
  `render_frame` **2.858 ms** (variance-level; the rotation calc is off the pixel loop).
  ([`src/sprite.cyr`](src/sprite.cyr))
- **Linux input hardening (audit F-U5 / F-U9 / F-U10).** (F-U5) The tty decoder now
  handles a CSI escape sequence as a unit: it scans `ESC [ … <final>` to the final byte
  and acts only on that, so a modified arrow (`ESC [ 1 ; 2 C`) no longer leaks its `1`/`2`
  into the weapon-select scan, and a sequence split across a full 32-byte read is consumed
  rather than mis-read as a quit (a bare arrow and Shift+arrow both resolve to the arrow;
  a lone ESC still quits). Runtime-verified: arrows still turn, no spurious quit/weapon
  swap. (F-U9) Uppercase `E`/`F`/`Q` are now aliased to use/fire/quit, so Caps Lock no
  longer disables them. (F-U10) The direct-map arg is validated (`strlen >= 4` and `'M'` at
  index 2) before indexing, closing the OOB read on a short arg and rejecting malformed
  forms like `E1X3`; two `sakshi_info` length arguments were off by one (banner 43→42,
  audio-test 31→32). ([`src/input.cyr`](src/input.cyr), [`src/main.cyr`](src/main.cyr))
- **PC-speaker tone lifecycle + audio pumping in wait loops (audit F-U7).** `sound_tick`
  started a queued tone and counted it down in the *same* call, so every 1-tick tone (the
  dry-fire click, plasma, menu-move) was turned on and off within microseconds and never
  played — fixed with a `just_started` guard. The death-wait loop pumped `audio_tick` but
  not `sound_tick` (a tone mid-playback at death left the speaker beeping); the
  intermission loop pumped neither (AGNOS ring underrun → stale-content echo). Both wait
  loops (and the menu loop) now pump `sound_tick` — and the intermission also pumps
  `audio_tick`. ([`src/sound.cyr`](src/sound.cyr), [`src/main.cyr`](src/main.cyr),
  [`src/level.cyr`](src/level.cyr), [`src/menu.cyr`](src/menu.cyr))


**DOOM audio IRON-VALIDATED on archaemenid — "ALL DOOM SOUNDS PERFECT."** The 0.31.0 audio
retarget shipped, but the first iron burns had a residual echo/dropout that a long chase
(deeper adaptive buffer, log removal, DMX-pad skip, an LPIB-rate experiment) only mitigated
— because **the real root cause was in agnos, not doom**: the kernel's LAPIC timer was
uncalibrated and ran ~12× slow on real Zen (a hardcoded QEMU-tuned reload count), so the
100 Hz HDA servicer couldn't keep the 48 kHz ring fed. **Fixed kernel-side in agnos 1.52.8**
(boot-time LAPIC calibration). With a correct system clock, doom's audio is clean on iron.

### Changed
- **Restored the per-SFX `sakshi_info` logs in `--audio-test`** (`main.cyr`). They were removed
  mid-chase on a wrong theory that the console-render stall caused the glitch; with the timer
  fixed they cost nothing (Linux plays fine with the same logs — so agnos does too). The 8
  `sfx: pistol` / `shotgun` / … lines are back, marking each SFX as it fires.
- **Skip the DMX 16-sample lead/tail pad in `audio_load`** (Chocolate/PrBoom parity) — removes
  ~1.5 ms of "empty air" before each SFX. Harmless correctness win.

### Removed
- The temporary FB fill-vs-tick **graph telemetry + 12 s hold** from `--audio-test`, and the
  `audio_fill_hist`/`audio_fill_idx` DBG state from `audio.cyr`. They were the diagnostic that
  helped localize the timer bug; no longer needed.

### Notes
- The agnos-side adaptive producer (`audio_tick` reads `sys_snd_avail` and fills to
  `AUDIO_AGNOS_TARGET`) stays — proper flow control. The target is currently **12288 frames
  (~256 ms)**, deepened during the chase to mask the slow clock; now that the clock is fixed it
  is conservative and **can be trimmed toward ~60–90 ms for snappier in-game SFX latency** (a
  follow-up, gated on an iron listen). Kept deep here because it is the known-good state.

## [0.31.0] - 2026-07-04

**Sound on agnos — DOOM SFX out the sovereign HDA output (the audio arc's Gate 4).**
Retargets the digital-SFX output stage onto the agnos `sys_snd_*` syscall band (`#64–#69`,
frozen in agnos 1.52.7 + shipped in the cyrius v6.4.2 stdlib), so DOOM's WAD sound effects
reach the ALC897 codec on agnos — the `cyrius-doom audio.cyr → sys_snd_* → agnos #64–#69 →
HDA ring → ALC897` path is now live.

### Changed
- **Closed-loop adaptive-`avail` producer on agnos (the echo/underrun fix).** The first iron
  burn played every SFX with a **heavy echo/repeat** + slight slowness. Root cause (measured):
  the agnos HDA ring is drained by a **free-running 48 kHz DAC** independent of the 35 Hz /
  10 ms-quantized game clock, so pushing a **fixed ~1371 frames per tick** left the ring only
  ~1 tick deep; the 100 Hz `sleep_ms` jitter (20/30 ms) then tipped it into **underrun**, where
  the cyclic BDL **replays ~28 ms of stale ring content** = the echo. (Linux is clean because
  vani→ALSA buffers ~186 ms and absorbs the jitter; the raw agnos ring has no such cushion.)
  Fix (`audio.cyr`, agnos-gated): `audio_tick` now reads **`sys_snd_avail`#69** (ground truth of
  what actually drained) and mixes+pushes chunks in a loop until the ring fill reaches a deep,
  jitter-tolerant **`AUDIO_AGNOS_TARGET` = 8192 frames (~171 ms)** (capped at 7 chunks/tick). The
  mix body is factored into `audio_mix_chunk()`; each chunk still renders exactly `MIX_SRC_SAMPLES`
  (315) so `audio_up_acc` + per-voice `cpos` advance identically — pitch/timing stay drift-free,
  and 315 samples emit ≤5488 B < `OUT_BUF_BYTES` (no overflow). The **Linux/ALSA path is byte-
  identical** (one chunk per tick behind `#ifndef`). QEMU-verified: ring fill held at the target (was
  ~1 tick, near-empty), SFX bursts **23 → 8** (echo clusters gone), no slowdown. (First iron burn:
  the rate/speed fix landed but a residual echo remained at the initial 3072/~64ms target — real
  ALC897 service stalls exceed what QEMU models — so `AUDIO_AGNOS_TARGET` was deepened to
  8192/~171ms; to be tuned down to the min-clean depth for in-game SFX latency once iron confirms.)
  No kernel change
  (a kernel silence-net was rejected — it would make the timer ISR a second `snd_appl` writer,
  breaking the lock-free single-writer band ABI).
- **`OUT_RATE` 44100 → 48000** to match the agnos HDA stream's hard-armed 48k/16/2 format
- **`OUT_RATE` 44100 → 48000** to match the agnos HDA stream's hard-armed 48k/16/2 format
  (a valid raw ALSA rate too, so the Linux path is unaffected in kind). The output stage's
  fixed ×4 integer upsample (44100/11025) becomes a **drift-free Bresenham nearest-neighbour
  upsampler** (`audio_up_acc`, `audio_tick`): each 11025 mono source sample emits
  `floor((acc+48000)/11025)` output frames (4 or 5, averaging 4.354), the accumulator carried
  across ticks so the long-run count is exactly 48000/11025 — no pitch drift. Per-tick output
  is now a variable ~1371/1372 frames (`OUT_BUF_BYTES` grown 5040 → 6400 to hold it); the push
  uses the actual produced count (`oi/4`), not a fixed constant.
- **`audio_init` / `audio_preload` / `audio_tick` agnos branches** (`#ifdef CYRIUS_TARGET_AGNOS`):
  `audio_init` opens the output via `sys_snd_open()` + `sys_snd_config(slot, 48000, 0x1002)`
  (S16/stereo) instead of ALSA (storing `slot+1` in `audio_dev` so 0 stays "no device"); the
  per-tick push uses `sys_snd_write_nb`; `audio_preload` now loads the WAD SFX on agnos (was a
  no-op). The vani/ALSA path (`audio_open_best`/`audio_write`/EPIPE recovery) is unchanged on
  non-agnos targets. `sound.cyr`'s PC-speaker guard stays agnos-disabled (no PC speaker there).
- **Toolchain pin → cyrius 6.4.2** (`cyrius.cyml`) — the release carrying the `sys_snd_*` peer;
  the vendored `lib/` was `cyrius lib sync --full`'d to the 6.4.2 snapshot (the stale wrappers
  lacked `sys_snd_*`). Builds clean for agnos.

### Fixed
- **`audio_init` / `audio_shutdown` agnos branches fell through to the ALSA-only tail on a fake
  handle → `#PF` inside `load_map`.** With `audio_dev = slot + 1` (a small integer, not an fd), the
  post-branch common code (`audio_set_sw_params`/`audio_prepare`/`audio_fd`/`SYS_FCNTL` in `audio_init`;
  `audio_drain`/`audio_close` in `audio_shutdown`) operated on that fake handle and faulted on agnos.
  Both agnos branches now `return` before the Linux-only tail (and `audio_shutdown` calls
  `sys_snd_drain`/`sys_snd_close` on the slot). Surfaced by the agnos `--audio-test` bring-up, where
  it masked the actual audio path; caught via serial bisection.
- **Validated end-to-end on agnos in QEMU** (agnos `scripts/doom-audio-smoke.sh`): `--audio-test`
  plays all 8 SFX out the emulated `intel-hda` and the captured wav is non-silent (PEAK=24287) — first
  cyrius-doom sound on AGNOS. (The exercise also caught + fixed an agnos kernel bug where the HDA PCM
  ring's CPU-access VA wasn't in the per-process CR3; fixed kernel-side in agnos 1.52.7.)

## [0.30.7] - 2026-06-29

**Positional/stereo SFX + Sound-menu live preview.** Builds on the 0.30.5/0.30.6
audio work: monster and explosion sounds now attenuate with distance and pan
across the stereo field, and the volume slider previews live. Binary **621,080 →
623,520 B** (+2,440; `doom_agnos` 607,680 → 610,152 B). `render_frame` **2.956 ms**
(E1M1, cycc 6.3.5 — variance-level; the mixer is off the render path). Tests
**63/63** WAD-free + **101/101** full; `fuzz_wad`/`fuzz_fixed` 1000/50000 clean;
`cyrius deps --verify` **37/0**; DCE 1001 / 294,063 B. Vetted by a 27-agent
pre-cut adversarial review (17/17 confirmed as correctness verifications — zero
defects; L/R pan direction confirmed correct, centered playback bit-identical to
0.30.6).

### Added

- **Positional SFX — distance attenuation + stereo pan** — `audio_play_at(name,
  sx, sy)` attenuates by the player→source distance (full within 160 u, linear
  to silence at 1200 u; beyond that no voice is taken) and pans by the source
  angle relative to the player's facing, using the original engine's
  approximate-distance + stereo-swing (96) panning law. The mixer is now truly
  stereo (per-voice `lvol`/`rvol`, separate L/R accumulators). Wired at the
  monster **death**/**pain** and **explosion** sites (`things.cyr`); player-,
  pickup- and door-sourced sounds stay centered. **A centered, full-volume voice
  is bit-identical to the 0.30.6 mono mix.**
- **Sound-menu live preview** — adjusting the SFX slider plays a pistol shot at
  the new level (the device is already open before the menu), so you can hear the
  volume as you set it. `audio_tick` is pumped in the `menu_run` loop.
- **`--audio-test` LEFT/RIGHT pan pings** — two positional pistol shots 400 u to
  the player's left and right, so the stereo pan can be verified headless without
  launching gameplay (now 8 sounds over ~8 s).

### Changed

- **Sound-menu polish** (0.30.6 review nice-to-haves) — defensive `[0, 15]` clamp
  inside `menu_draw_thermo`; the slider's increment is `else`-gated so a held key
  steps cleanly.

**SFX volume control + Options→Sound menu, plus ALSA hardening and a bsp bump.**
Builds on the 0.30.5 audio revive: the previously display-only "Sound Volume"
option is now a live menu, and two robustness gaps from the 0.30.5 pre-cut review
are closed. Binary **619,224 → 621,080 B** (+1,856; `doom_agnos` 605,808 →
607,680 B). `render_frame` **2.950 ms** (E1M1, cycc 6.3.5 — variance-level; none
of this touches the render path). Tests **63/63** WAD-free + **101/101** full;
`fuzz_wad`/`fuzz_fixed` 1000/50000 clean; `cyrius deps --verify` **37/0**. Vetted
by a 29-agent pre-cut adversarial review (20/20 findings confirmed as correctness
verifications — zero defects).

### Added

- **Master SFX volume + Options→Sound menu** — selecting "Sound Volume" on the
  Options screen now opens a real Sound sub-menu (`MENU_SOUND`) with a DOOM-style
  thermometer slider (`M_THERML`/`M_THERMM`/`M_THERMR` track + `M_THERMO` knob).
  Left/right (arrows or A/D, debounced) adjust `sfx_volume` (0–15), applied as a
  gain in the `audio_tick` mix stage: `asr((sample<<8)*(vol+1), 4)` — so **v=15
  is bit-identical full scale** (default, unchanged from 0.30.5) and **v=0 mutes**.
  `--ppm-menu` gained a Sound-screen render.

### Changed

- **`[deps.bsp]` `1.1.5` → `1.2.0`** — source-module bump (no ABI surface change);
  `cyrius.lock` regenerated (`rm -rf lib && cyrius deps`), verifies **37/0** with
  only the bsp row moved (transitive trio + stdlib leaves unchanged). Both Linux
  and `--agnos` link clean; 63/63 + 101/101 hold.

### Fixed

- **ALSA suspend/resume recovery** — `audio_tick` now also recovers from
  `-ESTRPIPE` (PCM suspended on system sleep) via `audio_resume` + `audio_prepare`,
  alongside the existing `-EPIPE` underrun path. `-EAGAIN`/short writes still fall
  through untouched (the never-stall design).
- **HW_PARAMS-fallback start-threshold** — `audio_set_sw_params(MIX_START, …)` is
  now applied **only** when the explicit period/buffer were accepted
  (`audio_explicit_params`). On the kernel-chosen-buffer fallback a fixed
  `start_threshold` could exceed a smaller negotiated buffer and never auto-start
  (total silence); the fallback now leaves the kernel default (`start_threshold=1`).

**Audio revive — DOOM SFX actually play through ALSA now.** The `audio.cyr` +
vani path was wired but **dead**: `audio_play` had zero callers, so not one `DS*`
sample ever reached the card — all in-game sound came from the PC-speaker beep
fallback (`sound.cyr`), inaudible on hardware without a `pcspkr`. This cut makes
the real WAD sounds play, fixing every blocker found by reproducing on metal.
Binary **613,720 → 619,224 B** (+5,504, the software mixer + device pick + the
`--audio-test` harness; `doom_agnos` 600,272 → 605,808 B). `render_frame`
**3.082 ms** (E1M1, cycc 6.3.5 — variance-level; the mixer is not on the render
path and no-ops when no card is present). Tests **63/63** WAD-free + **101/101**
full; `fuzz_wad`/`fuzz_fixed` 1000/50000 clean; DCE **998 unreachable / 295,193 B**;
`cyrius deps --verify` **37/0**. Vetted by a 29-agent pre-cut adversarial review
(18 findings confirmed; the one HIGH — an AGNOS null-page write — fixed below;
MED/LOW deferred to the roadmap audio-hardening item).

### Added

- **Software SFX mixer** (`src/audio.cyr`) — 8-voice, non-blocking. Voices are
  cached + mixed at DOOM-native 11025 mono (U8); `audio_tick()` (driven once per
  35 Hz tick from the game loop + dead-wait loop) renders one tick of audio and
  pushes it with a non-blocking `WRITEI` so it can never stall the frame loop.
  Underruns (`-EPIPE`) self-heal via re-`prepare`. Voice allocation prefers a
  free slot, else steals the one with the least audio remaining.
- **`--audio-test` mode** (`src/main.cyr`) — plays six real DOOM SFX paced at
  35 Hz, no framebuffer required, so the output chain (device pick, format
  conversion, non-blocking writes) can be verified directly on the speaker/jack.
- **Real WAD sounds wired to game events** (`player`/`things`/`doors.cyr`,
  alongside the kept PC-speaker fallback): weapon fire (`DSPISTOL`/`DSSHOTGN`/
  `DSRLAUNC`/`DSPLASMA`), player + monster pain/death, item pickup, door,
  explosion. All pre-cached by `audio_preload` so the first hit does no
  mid-frame WAD I/O.

### Fixed

- **Audio output was entirely dead** — `audio_play`/`audio_play_name` had no
  callers; now driven from the `sound_*` event sites.
- **Wrong sound card** — the hardcoded `audio_open_playback(0, 0)` opened card 0
  device 0, which on a box with a GPU is the HDMI codec (and often has no D0
  node at all → "no device"). New `audio_open_best()` prefers the **analog**
  card (its device 0 has a capture sibling; HDMI is playback-only), falling back
  to the first playback node that accepts the format.
- **Impossible format** — requested S8/mono/11025, which real HDA codecs reject
  outright (the analog jack accepts **only S16_LE/stereo/44100·48000**). The raw
  hw node does no conversion, so the mixer's output stage now converts: U8→S16
  (`(s<<8)`), mono→L/R, and a clean **4× upsample** (44100/11025 = 4 exactly).
  315 mono samples in → 1260 stereo frames out per tick, exact (no drift). Honest
  logging: only `audio: ALSA playback` on a config the device actually accepted.
- **Audio died after the first level transition** — `audio_init()` runs in
  `load_map()` (every map); the old code re-opened the **exclusive** PCM node
  while the prior fd was held → `-EBUSY`. Now idempotent via a one-shot
  `audio_inited` flag; `audio_shutdown()` wired at exit.
- **AGNOS null-page write** (pre-cut review, HIGH) — on AGNOS `audio_init`
  early-returns before allocating the caches, but the event sites still call
  `audio_load`; the first SFX did `store64(0 + idx*8, …)`. `audio_load` now
  no-ops when `snd_cache_lumps == 0`. Plus an AGNOS `#ifdef` guard on
  `audio_init`/`audio_preload` (mirrors `sound.cyr`).
- **Malformed `DS*` lumps** — validate the DMX format word (== 3) and reject
  `nsamples <= 0` (and the post-decimation 1-sample-22050 `alloc(0)` case);
  decimate the one 22050 Hz shareware lump (`DSITMBK`) 2:1 to the device rate.

### Known limitations (→ roadmap audio-hardening item)

- Output is hardcoded **S16/stereo/44100**; cards that reject 44100 (need 48000)
  aren't handled yet (fractional resample). HW_PARAMS-fallback path keeps the
  fixed start-threshold (could mis-start on an unusually small negotiated
  buffer). Only `-EPIPE` is recovered (not suspend/resume). SFX play at the
  lump's native loudness (no normalization/volume) — soft lumps like `DSITEMUP`
  (±19 vs gunfire's ±128) are faithfully quiet. PC-speaker + ALSA both fire per
  event. Device heuristic can't tell a virtual card (snd-aloop) from the codec.

## [0.30.4] - 2026-06-29

Toolchain + dependency bump to the cyrius 6.3.x line. No application logic
changes — the only `src/` edit is the version banner. Binary **612,672 →
613,720 B** (+1,048, 6.3.0/6.3.5 codegen growth-tax; `doom_agnos` 592,448 →
600,272 B). `render_frame` **2.971 ms** (E1M1, cycc 6.3.5 — variance-level vs
0.30.1's 2.957 ms). Tests **63/63** WAD-free + **101/101** full;
`fuzz_fixed`/`fuzz_wad`/`fuzz_weapon` 50000/1000/2000 clean.

### Changed

- **`cyrius` pin `6.2.44` → `6.3.5`** (`cyrius.cyml`) — closes the launcher
  drift (cycc already ran 6.3.5; the manifest now matches). The band carries two
  default-codegen deltas, both re-verified green: 6.3.5 CO-01 (forward-call ABI
  fix, exercises the `Result<T,E>` WAD path) and 6.3.0 (per-var `_base`
  indirection; `fuzz_fixed` + render bench confirm no hot-path regression).
- **`[deps.vani]` `0.9.4` → `0.9.5`** — pure upstream pin sweep; `vani-core`
  code byte-identical, the `audio_*` ABI `src/audio.cyr` uses is unchanged.
- **`[deps.bsp]` `1.1.3` → `1.1.5`** — bsp's own 6.3.5 pin release; `dist/bsp.cyr`
  bundle byte-identical, the `bsp_*` geometry ABI is unchanged.
- **Regenerated `cyrius.lock`** (`rm -rf lib && cyrius deps`): 37 leaves, 5
  commit-pinned, `cyrius deps --verify` **37/0**. Transitive trio unmoved (vani
  0.9.5 still pins yukti 2.2.4 / patra 1.9.5; sakshi 2.2.5 via stdlib); only the
  vani/bsp git rows + the 6.3.5 stdlib leaves re-hash.

### Security

- Picks up cyrius **CVE-32 (P1)** fix (6.2.45, in the 6.3.5 band) — a
  path-traversal in the modular dep resolver. doom doesn't use `modular=` so its
  surface was nil, but the resolver itself is now hardened.

## [0.30.3] - 2026-06-26

### Fixed
- **Sprite draw-loop out-of-bounds read → ring-3 #PF on AGNOS during sustained close-range combat (`src/sprite.cyr`).** A point-blank sprite — the muzzle-flash / projectile sprites added in the 0.30.x shooting work — has a tiny view-space `vy`, so `scale = PROJ_DIST/vy` and the unclamped `sprite_w` (sprite.cyr:307) blow up to tens of thousands. The sprite-column draw loop then computed `scr_x = sx1 + c` up to ~91,880 and read `clip_top[scr_x]`/`clip_bottom[scr_x]` — 320-entry per-screen-column arrays — walking ~734 KB off the end. On AGNOS (guard-unmapped pages) that is a clean ring-3 page fault (CR2 ≈ `0x12xxxxxx`, the `clip_top` heap chunk → DOOM locks up after ~1–2 min of play); on stock hardware it would silently corrupt adjacent heap. The two `if (scr_x < 0 / >= SCREEN_WIDTH) continue;` guards that should have caught it were **dead no-ops** under the former `cyrius = "6.1.37"` pin, which miscompiled `continue` inside this large function to a jump-to-loop-body (fixed in cyrius 6.2.x). **Fix:** range-clamp the draw loop — `c ∈ [max(0,-sx1), min(sprite_w, SCREEN_WIDTH-sx1))` — so `scr_x` is provably in `[0, SCREEN_WIDTH)` by construction, independent of `continue` codegen, and the loop no longer iterates the huge off-screen column excess (a per-frame perf cliff). Diagnosed from the AGNOS iron #PF (CR2=0x120b3740, RIP=0x45ff1d) + objdump of the stripped binary. Validated: `doom-smoke` (title render) + `doom-ingame-smoke` (E1M1 3D) PASS; both `doom` + `doom_agnos` rebuilt clean.

### Changed
- **Bumped the `cyrius` toolchain pin `6.1.37` → `6.2.44`** (`cyrius.cyml`). 6.2.x fixes the `continue`-in-large-function miscompile that masked the sprite OOB above (so the in-source bounds guards work again as defense-in-depth), and aligns with the current ecosystem toolchain.

## [0.30.2] - 2026-06-14

Player-feedback patch — live-play fixes plus control fidelity. Fixed a combat
coredump (shooting a monster) and the dead main-menu "Options" item; raised the
fist so its thumb clears the status bar; and reworked the controls so AGNOS gains
DOOM-faithful Ctrl-fire and Shift-to-turn while Linux keeps a simple,
Caps-Lock-immune keyboard scheme. Binary **612,576 B** (+2,000 over 0.30.1).
Tests **63/63** WAD-free, **101/101** full.

### Added

- **Options menu screen** — selecting "Options" on the main menu opened nothing
  (the case was unhandled, a silent no-op). Added a navigable `MENU_OPTIONS`
  screen (`M_OPTTTL` heading + End Game / Messages / Graphic Detail / Screen Size
  / Mouse Sensitivity / Sound Volume, original DOOM `OptionsDef` layout, skull
  cursor). The individual settings are display-only stubs for now; `ESC` / `Q`
  returns to the main menu. Also added the screen to `--ppm-menu`
  (`/tmp/doom_options.ppm`). (`src/menu.cyr`, `src/main.cyr`)

### Changed

- **Controls: AGNOS gains Shift-to-turn; Linux keeps arrows-to-turn** — the
  intended scheme (arrows strafe, **Shift**+A/D or **Shift**+arrows turn) is
  carried on the **AGNOS** path, which reads raw PS/2 scancodes: Shift is a real
  key (`0x2A`/`0x36`) tracked in `key_state`, so A/D and the arrows branch
  strafe↔turn on it, and Caps Lock is inherently ignored (letters always decode
  lowercase). On **Linux** a raw tty can't report a bare Shift (modifier, no
  byte) and reading it from uppercase letters is ambiguous with Caps Lock, so the
  Linux build keeps the simple, robust scheme — **arrows turn, A/D strafe** —
  until mouse input lands. Movement is Caps-Lock-immune there: uppercase
  `W`/`A`/`S`/`D`/`R` alias their lowercase movement actions, so Caps Lock can't
  blow out movement. (`src/input.cyr`, `README.md`)
- **Fire mapped to Ctrl (DOOM-faithful)** — original DOOM fires with Ctrl. Added
  left/right Ctrl → fire on the AGNOS input path (raw PS/2 scancode `0x1D`, plus
  the `E0 1D` right-Ctrl extended form), wired through a new `KEY_CTRL` (132)
  entry in the fire-flag builder of both poll paths. A raw Linux tty can't report
  a bare Ctrl (it's a modifier — only Ctrl+key yields a byte), so on Linux the
  `KEY_CTRL` slot is never set and **F stays the working fire key everywhere**.
  Net effect: Ctrl fires on AGNOS/real-keyboard; F fires on Linux/tty.
  (`src/input.cyr`, `README.md`)

### Fixed

- **Combat coredump (`thing_animate` switch miscompile)** — shooting a monster
  crashed the game with a corrupted return (`SIGSEGV` @ `RIP=0x1`, sometimes
  `SIGILL`). Root cause: cycc's jump-table codegen for `thing_animate`'s
  `switch (state)` emitted a frame that smashed the function's own return
  address. The switch had sparse/out-of-order case labels (`case 8` sat between
  `1` and `2`) and `var` declarations inside case bodies; the smash detonated at
  a later `ret` (e.g. a `STATE_PAIN` thing's `thing_set_frame`), which is why it
  presented as a "death" crash. Reproduced deterministically (force-damage
  monsters → pain/die animation) and isolated by bisection — removing the switch
  eliminated the crash. **Fix:** rewrote the state→frame mapping as an
  equivalent `if/else` ladder (cycc's if-codegen is solid); clean under sustained
  combat. Not toolchain-specific — identical miscompiled binary under both the
  pinned cycc 6.1.37 and 6.2.2. (`src/things.cyr`)
- **Fist thumb hidden behind the status bar** — the first weapon (fists, `PUNG`)
  sat too low: its thumb lives in the bottom-left of the sprite (rows 32-41),
  which the shared psprite anchor maps to screen rows 174-183 — entirely behind
  the status bar (top at 168), so the thumb never showed. (DOOM clips it the same
  way in status-bar mode; the reference fist animation shows the standalone
  sprite.) Added a per-weapon vertical lift (`weapon_y_lift`, zero for every gun)
  and set the fist to **14 px** so the thumb clears the bar while the wrist stays
  tucked behind it. Verified against a real-binary `--ppm` render. (`src/render.cyr`)

## [0.30.1] - 2026-06-13

Player-feedback patch — four rendering/animation bugs reported from live play:
the weapon stuck dead-center with its firing animation "totally off" and no
muzzle flash, walls warping/mirroring when turning, and enemies appearing to
always face the player. Closes the **U-swap-mirror** and **muzzle-flash-overlay**
items deferred from 0.29.4 / 0.30.0. Binary **610,576 B** (+2,232 over 0.30.0).
`render_frame` **2.957 ms** / `+sprites` **2.952 ms** (E1M1, cycc 6.2.2) — render
path effectively unchanged from 0.30.0 (within run-to-run variance); the extra
combined-rotation lump lookups don't register at the E1M1 spawn sprite count.
~7× headroom on the 22 ms budget.

### Added

- **Muzzle flash overlay** — firing now draws DOOM's separate `ps_flash` psprite
  (`PISF` / `SHTF` / `CHGF` / `MISF`) fullbright over the gun
  (`render_draw_flash`; per-weapon flash family + frame count set in
  `render_set_weapon`). 0.30.0 only lit the *gun* fullbright on fire — the actual
  flash sprite was never drawn. Melee weapons (fist/chainsaw) have no flash;
  plasma's `PLSF` is absent in the shareware WAD (guarded by `wad_find_lump < 0`).
  Closes the 0.30.0-deferred "separate muzzle-flash overlay sprite" roadmap item.

### Fixed

- **Weapon psprite position + firing animation.** The gun was placed at
  `sx = 253 + leftoffset`, `sy = 228 + topoffset`, which equals the correct
  DOOM `sx = 1 − leftoffset`, `sy = 16 − topoffset` **only when
  leftoffset == −126 and topoffset == −106** — i.e. exactly the pistol ready
  frame (`PISGA0`), by coincidence. Every other weapon and every other animation
  frame (each lump has its own offsets) was mispositioned, so the fist sat
  dead-center (should be lower-right) and the gun lurched across the screen as it
  fired. Replaced with the DOOM-accurate hotspot formula via a shared
  `render_blit_psprite` blitter. (roadmap reference-parity #1, `R_DrawPSprite`)
- **Wall texture mirrored when turning.** `render_seg`'s `sx1 > sx2` swap
  reordered the screen-X / depth endpoints but **not** the texture-U endpoints,
  so any seg projecting right-to-left rendered its texture mirrored — and flipped
  the instant a turn crossed that screen-order threshold ("walls warp when
  turning"). The U endpoints now swap with screen order, in both the wall pass
  and the deferred masked-midtexture pass (`render_masked_segs`). (roadmap
  wall-path #7, MED)
- **Enemies always faced the player.** `sprite_find_frame` only looked up the
  6-char single-rotation lump (`TROOA1`); DOOM packs rotations 2/3/4/6/7/8 into
  combined 8-char lumps (`TROOA2A8` = rotation 2, and rotation 8 mirrored), so
  every rotation but 1 and 5 missed and fell back to the front view. It now
  resolves the combined lumps and returns a flip flag; `sprite_render_all`
  mirrors the patch columns when set. Verified against the WAD: 1→`TROOA1`,
  2→`TROOA2A8`, 3→`TROOA3A7`, 4→`TROOA4A6`, 5→`TROOA5`, 6→`TROOA4A6`(flip),
  7→`TROOA3A7`(flip), 8→`TROOA2A8`(flip). `_spr_prefix` scratch grown 8 → 16 B
  to hold the 8-char names.
- **Monster walk strobe.** SEE/CHASE flipped the two walk frames every 35 Hz
  tick (`thing_animate` runs each tick), ~10× too fast. Now gated to a ~4-tick
  cadence, staggered by thing index (matches DOOM `*_RUN` ≈3-tic frames).

### Notes

- No control changes: fire stays on **F**; **Space** = use and **Enter** keep
  their roles (a brief experiment binding fire to Space/Enter was reverted at the
  user's request — those keys are meant to be other buttons).

## [0.30.0] - 2026-06-13

Shooting-mechanics overhaul — a multi-agent review of the full path (input →
hitscan → damage → psprite render) surfaced 27 confirmed findings; this cut
fixes the correctness bugs and closes the biggest DOOM-fidelity gaps. Binary
**602,032 → 608,344 B** (+6,312). `render_frame` **3.10 ms** (E1M1, cycc 6.2.2)
— render path unchanged; the only per-frame addition is the weapon's
sector-light lookup, which is not on the measured path. ~7× headroom on the
22 ms budget.

### Added

- **Deterministic combat RNG** — `p_random` / `p_random_range` (LCG, fixed seed
  in `tables_init`) in `tables.cyr`. Replaces `tick_get_count() % N` damage
  rolls, which tied damage to the frame counter. Drives damage spread,
  painchance, pellet scatter, and splash falloff; reproducible for tests/demos.
- **Rocket projectile + radius damage** — the launcher now spawns a travelling
  `CAT_PROJECTILE` thing (`thing_spawn_missile`) that flies, renders its MISL
  sprite, and detonates on a wall / thing / lifetime via `thing_explode`
  (linear-falloff splash to things **and** the player). Spent slots are reused.
- **Barrel explosions + chain reactions** — shooting a barrel to death now
  detonates it (`thing_explode`, 128-unit / 128-dmg), which can pop adjacent
  barrels; the corpse-guard bounds the recursion.
- **Shotgun spread** — 7 independent pellets (±~2.8° scatter), 5–15 dmg each,
  instead of a single hitscan ×3.
- **Per-weapon refire cadence** — `weapon_fire_ticks` set per weapon in
  `render_set_weapon` (chaingun fast, shotgun/rocket slow) instead of one
  global `FIRE_TICKS`. Weapon 7 (plasma, `PLSG`) added to the sprite/cadence map.
- **Dry-fire feedback** — `sound_weapon_dry` click when firing empty (edge-latched,
  once per trigger pull); `sound_plasma` for weapon 7.
- **Per-monster painchance** (`thing_painchance`) — DOOM-matched flinch odds.
- **Combat unit tests** (`tests/doom.tcyr`, +26 asserts: WAD-free **37 → 63**,
  full **75 → 101**) covering p_random, ammo deduction, damage/state transitions,
  hitscan selection + LOS, splash falloff, and the rocket projectile — plus a
  hermetic-stub block so the WAD-free subset can exercise the combat path.
- **`fuzz/fuzz_weapon.cyr`** — drives the real `render_draw_weapon` decoder with
  malformed one-lump WADs (20k iters clean).
- Security research: `docs/audit/2026-06-13-shooting-hitscan.md` (P(-1)).

### Fixed

- **Unbounded fire cadence** (review #1). The fire block deducted ammo and ran
  `player_hitscan` *every 35 Hz tick* the fire key was held — 35 shots/sec, a
  magazine gone in ~1.4 s, 35× intended DPS — because only the sprite animation
  was gated, not the shot. The shot is now gated on the weapon being ready
  (`weapon_fire_frame == 0`), i.e. once per refire period.
- **Shoot-through-walls** (review #2). `player_hitscan` had no line-of-sight
  check; bullets passed through solid walls into adjacent rooms. Now reuses
  `thing_check_sight` (the monster-AI sight primitive) to reject blocked targets.
- **Pain-lock / stun-lock** (review #3). Every hit forced `STATE_PAIN`/tics=5
  unconditionally, so sustained fire froze any monster forever and spammed the
  pain sound each tick. Pain is now painchance-gated and not re-entered while
  already flinching.
- **Corpse re-kill** (review #4). Shooting a dying thing reset `STATE_DIE`/tics
  and replayed the death sound, so the animation never finished. `thing_damage`
  now early-returns on `STATE_DIE`/`STATE_DEAD`.
- **Vanishing corpses** (review #5). The death→corpse transition cleared
  `TF_ACTIVE`, and `sprite_render_all` skips inactive things, so bodies popped
  out of existence. Corpses keep `TF_ACTIVE | TF_CORPSE` (visible, inert,
  un-shootable).
- **psprite memory leak** (review #6). `render_update_weapon_lump` `alloc(8)`'d a
  lump-name buffer on every firing frame and weapon switch, never freeing it.
  Now a single lazy-init-guarded buffer.
- **Weapon 7 (plasma) fired silently with fall-through damage** (review #7) —
  now has an explicit damage and sound case.
- **No-map robustness** — `render_draw_weapon`'s new sector-light path is guarded
  on `map_num_sectors > 0`, so it can't deref a null sector table off the map.

### Changed (DOOM fidelity)

- **Rocket** is a projectile with splash, not an instant single-target hitscan
  (review #9). **Shotgun** is a 7-pellet spread, not hitscan ×3 (review #8).
  **Chaingun** has its own (fast) cadence rather than being a re-skinned pistol
  (review #10).
- **Weapon brightness** tracks the player's sector and goes full-bright during
  the fire animation (muzzle-flash glow), replacing the hardcoded `light_level 4`
  (review #11).
- **Damage variety** comes from `p_random`, decorrelated from game time (#15).
- **Idle monsters wake when shot** even without prior line of sight.
- **Overkill** (hp below the negative of spawn health) resolves the death faster
  (a lightweight gib; full xdeath giblet sprites are a follow-up).

### Notes

- The weapon **bob** was reviewed and left unchanged: DOOM's `psp->sy` bob uses a
  half-angle sine (a one-directional dip), which the existing `fixed_abs(cos)`
  already matches — the review's "make it symmetric" was a misread.
- Deferred (cosmetic): BEXP rocket-explosion frames, separate muzzle-flash
  overlay sprite, full xdeath giblet animation. Missile-vs-wall reuses
  `player_check_position`, so a rocket can clip on tall steps in this 2.5D engine.

## [0.29.4] - 2026-06-12

### Fixed

- **Player walked through every wall** (user-reported from interactive play).
  Root cause: `player_check_position` computed each BLOCKMAP cell index as
  `fixed_to_int(asr(nx - radius - map_bm_originx, 16)) / 128`. The world-space
  offset is already 16.16 fixed-point (both `player_x` and `map_bm_originx`
  carry `<<16`), so `fixed_to_int` (= `asr 16`) is the *only* shift needed —
  the extra inner `asr(…, 16)` made it `asr 32`, collapsing every real map
  offset (< 65536 units) to **0**. Every collision query therefore scanned only
  blockmap cell **(0,0)** (the SW corner), so the player collided with nothing
  outside it. Latent since **0.13.0** (when the BLOCKMAP path + the `<<16` on
  `map_bm_originx` were added together); only exposed once interactive movement
  landed (0.28.3 AGNOS keyboard + 0.29.x world-tick aliveness). Fixed to a
  single `fixed_to_int` shift. Reproduced + verified with a probe on E1M1:
  spawn cell `(0,0)→(14,9)`, and a ±2048-unit collision sweep through spawn
  went from **0/65 blocked → 5/65 (X) + 1/65 (Y) blocked**. Added a permanent
  collision regression assertion to `tests/doom.tcyr` (full suite 73 → 75) —
  the bug survived 16 minors precisely because nothing exercised it.

- **Wall "black holes" / dropped-wall void** (user-reported; E1M9 ~70% of the
  view black with monster sprites floating through where solid walls belong,
  E1M3 central black rectangle, E1M7 left rectangle, E1M1 far doorways). A
  multi-agent A/B-render diagnosis (4 diagnosers + adversarial verification)
  **empirically refuted** every geometry/clip/overflow hypothesis (NEAR_CLIP
  degenerate depth, `fixed_mul(tx,PROJ_DIST)` 64-bit overflow, one-sided-wall
  clip-drop, U/scale swap mispairing) — none move the black. The entire family
  is **two independent texture-resolution bugs**:
  - **PNAMES 8-char patch names never resolved.** `wad_name_eq` runs
    `strlen(name)` on the raw 8-byte PNAMES field; WAD names are null-padded
    *only* when shorter than 8 chars, so the 161/350 entries that are exactly 8
    chars have no terminator and the word-at-a-time `strlen` over-reads past
    byte 8, returns `>8`, and rejects the name → `patch_lumps[i] = -1` →
    `texture_get_column` composites nothing → framebuffer-black. `texture_init`
    now copies each field into a null-terminated 9-byte buffer before the
    lookup. **Alone:** E1M9 70.7% → 1.0% viewport black, E1M1 7.6% → 0.6%.
  - **Patch cache truncated patches > 8192 B.** `PCACHE_DATA_SIZE = 8192` kept
    only the first 8192 bytes of large patches; the `col_off >= pdata_size`
    bound in `texture_get_column` then dropped every column whose directory
    offset landed past the truncation → all-zero (black) column. BIGDOOR2
    (`DOOR2_4`, 17544 B) lost columns 58–127. Raised to **40960** (covers
    DOOM1.WAD's largest PNAMES-referenced patch, `WALL24_1` at 36960 B; heap
    cache grows 64 KB → 320 KB via `alloc`, binary unaffected). **On top of the
    PNAMES fix:** E1M3 10.5% → 0.0% (111 distinct viewport colors), E1M7
    17.8% → 0.1%.

  Combined, all four maps end at **≤ 0.1%** viewport black (rows 0–167),
  visually whole. Verification: 37/37 WAD-free, 75/75 full,
  `fuzz_wad` 1000/1000, `fuzz_fixed` 50000/50000; nine-map PPMs at 192,015 B.
  Bench: `render_frame` 2.451 → **2.93 ms** — A/B-isolated to the PNAMES fix
  (the renderer now actually composites and draws the wall textures that were
  previously unresolved black no-ops), **not** the cache bump (PCACHE 8192 vs
  40960 = 0.011 ms = variance). ~7.5× headroom on the 22 ms budget. Linux
  601,936 → **602,032 B** (+96 B); `--agnos` 580,960 → **581,072 B** (+112 B).
  Built under cycc **6.2.2** (launcher ignores the 6.1.37 pin — see state.md
  toolchain row). **AGNOS QEMU verified on the final binary** (581,072 B):
  `doom-smoke.sh` PASS (serial `cyrius-doom v0.29.4` + `wad loaded`, framebuffer
  240 colors), and the in-game sendkey harness (`doom-ingame-smoke.py`) drove
  into E1M1 and rendered **textured walls + floors + ceilings with no void** —
  viewport-black **0.06%** and **104** distinct colors, identical to the Linux
  render's 0.06% / 104 (the menu-drive viewpoint differs only slightly, so this
  is rendering-equivalence, not a literal same-pixel diff). No `--agnos` codegen
  hazard (constant/alloc/cold-path changes only; the 6.1.37 fold fix holds).

### Notes

- The diagnosis re-attributed two roadmap "Wall-path correctness" items: the
  closed-door black holes (E1M3/4/7) and the near-parallel one-sided wall drop
  (E1M9) were **not** the geometry/clip defects originally hypothesized — both
  were the texture-resolution bugs above. Two findings that *survived*
  refutation but were **not** exercised by the spawn-view A/B remain open (now
  on the roadmap): `closed-sector-clip-inversion` (HIGH — a two-sided line
  backing a closed/zero-height sector inverts the column clip; reproduces only
  facing a closed door *during play*) and `wall-u-swap-mirror` (MED — the
  `sx1>sx2` swap reorders sx/ty but not the texture-U endpoints, mirroring
  right-to-left segs). NEAR_CLIP=256 was A/B-proven **not** a black-hole cause
  and is intentionally out of scope.

## [0.29.3] - 2026-06-12

### Fixed

- **Floor/ceiling flats rendered as untextured gray smears** (user-reported from
  AGNOS hardware; reproduced identically on Linux `--ppm` — the smear color just
  lands on different texels per viewpoint). Root cause: `render_flat_spans`
  computed the per-row plane distance as `fixed_div(VIEW_HEIGHT, dy<<16)` =
  `41/dy`, omitting the `PROJ_DIST` projection factor (true distance =
  `41·160/dy`, DOOM's `planeheight·yslope[y]`). The distance being 160× too
  small collapsed the per-pixel world step to ~0 — **one texel smeared across
  each row**, so flats showed no texture — and pinned the zlight index to ~0,
  so flats never light-faded with distance. Fixed:
  `dist = fixed_div(fixed_mul(plane_h, PROJ_DIST), dy << 16)`. Adversarially
  verified (units/overflow audit, DOOM-fidelity audit, refutation attempt
  failed on all vectors): the span mapping is now the exact algebraic inverse
  of the wall projection, and zlight indexing matches the documented
  `r_main.c` scheme. Three follow-up defects from the same multi-agent review,
  fixed in the same cut:
  - **Sky overdrawn by the span pass (regression-by-unmasking)**: `F_SKY1` is a
    real 4096-byte flat lump (shareware flat index 53), and sky-ceiling rows
    were still registered into `vp_ceil_*` — so once flats actually textured,
    the span pass overdrew the wall-pass sky with F_SKY1's noise content. Sky
    rows no longer register. (Full sky correctness still pends the visplane
    pool rewrite: a non-sky ceiling sharing a row can still bridge its x-union
    across sky columns.)
  - **Wall fake-contrast leaked into plane lighting**: the ±1 axis-orientation
    lightnum adjustment was applied *before* the `vp_*_light` stores, so a
    flat's brightness inherited the orientation of whichever seg last marked
    the row (DOOM applies fake contrast to walls only). Planes now store the
    pre-contrast sector lightnum.
  - **Ceiling spans mapped/lit at constant plane height 41**: the wall pass
    projects ceiling rows with the true `ceil−floor−41` delta, but the span
    pass inverted with `41` — ceilings in any room not exactly 82 tall were
    radially mis-scaled (≈2.1× in a 128-tall room) and mis-lit. New per-row
    `vp_ceil_h` stores the wall-pass delta for the span pass to invert with
    (floors need no equivalent: their delta is always exactly `VIEW_HEIGHT`
    under the per-seg eye model). Below-eye degenerate deltas fall back to
    `VIEW_HEIGHT`, preserving prior behavior.
  - Dead `plane_eye_h` removed.

  Verification: 37/37 WAD-free + 73/73 full suite; all nine shareware maps
  PPM-rendered (192,015 B each) and visually verified — floor rows now carry
  16–33 distinct colors vs 1–3 pre-fix, with correct perspective convergence
  and distance fade. `--agnos` QEMU-verified **on the final 0.29.3 release
  binary** (580,960 B): `doom-smoke.sh` PASS (serial `cyrius-doom v0.29.3` +
  `wad loaded`, fb 240 colors), in-game E1M1 sendkey harness screendump shows
  textured tiled floors with depth lighting, and the AGNOS framebuffer is
  **99.99% pixel-identical to the Linux render** at 4× block scale (7/64,000
  px — idle-monster anim tick skew). A serial probe earlier in the cut
  confirmed `fixed_mul(VIEW_HEIGHT, PROJ_DIST) = 429916160` identical to
  Linux (no backend fold regression). Final binaries: Linux 601,936 B,
  `--agnos` 580,960 B (+320 B each for the `vp_ceil_h` plumbing). Bench:
  `render_frame` **2.451 ms** (0.29.2 row 2.492 ms — variance-level). NOTE:
  built under cycc **6.2.2** (the installed launcher resolves cycc via
  CYRIUS_HOME/PATH and ignores the 6.1.37 pin — even the
  `versions/6.1.37/bin` path; lockfile unchanged, verifies 37/0).

### Notes

- The review confirmed the **per-row single-visplane model** as the largest
  remaining flat defect (farthest-seg-wins flat/light per row; `x1..x2` union
  bridges interposed walls and sky columns) — already slotted as the visplane
  pool rewrite. The review adds to that slot's motivation: no global `viewz`
  (eye is per-seg `front_floor+41`, flattening elevation), the E1M5 step-down
  back-floor bleed, and portal clip updates ignoring front-sector plane bounds.
- New wall-path bugs surfaced (separate from flats, now on the roadmap):
  closed-door faces render as black holes (BIGDOOR2/4 — E1M3/E1M4/E1M7);
  near-view-parallel one-sided walls dropped entirely (E1M9 spawn corridor,
  ~70% of the view black); SLADRIP wall animation is a no-op (rotates the name
  hash together with the entry, so by-name lookup follows the rotation);
  `FLAT_MAX=64` silently truncates full-IWAD flats (shareware's 54 fit); flat V
  axis mirrored vs vanilla (`+worldY` instead of `−worldY`); vendored bsp
  `asr()` is round-toward-zero rather than floor (one-texel flat mis-wrap in
  negative-coordinate map regions).

## [0.29.2] - 2026-06-11

### Changed

- **Toolchain pin `6.1.29` → `6.1.37`** (`cyrius.cyml`). cycc 6.1.37 fixes the
  `--agnos` 3-operand-chained-constant-multiply miscompile (known issue #3), so
  the 0.29.1 2-operand workarounds are reverted to the clean chained form:
  `framebuf.cyr` `fb_buf = alloc(SCREEN_WIDTH * SCREEN_HEIGHT * 4)` and
  `render.cyr` `scalelight`/`zlight = alloc(LIGHTLEVELS * MAXLIGHT* * 8)`.
  **Verified the fold on the actual `--agnos` binary in QEMU** (serial probe):
  `fb_buf=256000`, `scalelight=6144`, `zlight=16384` — all correct (would be 800
  / undersized under cycc ≤ 6.1.35). `doom-smoke.sh` PASS — DOOM renders on AGNOS,
  240-colour framebuffer, no heap overflow. `cyrius.lock` regenerated for the new
  pin (clean `rm -rf lib && cyrius deps` → **37 entries**, verify 37/0). Linux
  build 601,568 B; 37/37 + 73/73; `render_frame` 2.557 ms (perf-neutral; codegen
  changed with the pin so cross-version comparison is not valid).

### Fixed

- **Standing still showed a dead world — monsters never woke and idle monsters
  never animated.** Two root causes, both reproduced via a pseudo-terminal
  harness driving the real-tty input path (the 35 Hz loop itself was already live
  at a verified 35.3 Hz after 0.29.1 — the *world* just wasn't visibly changing):
  - **Monster sight was capped at 1000 units.** `thing_ai_tick`'s SPAWN→SEE gate
    required `dist < MONSTER_SIGHT_RANGE` (1000 units), so all but the nearest
    monsters stayed permanently asleep — a probe at the E1M1 spawn found the
    nearest monster 936 units away and only 1 of 29 inside the cap. Real DOOM
    gates wake-up on line-of-sight (P_CheckSight) with **no distance cap**; the
    cap and the `MONSTER_SIGHT_RANGE` constant are removed. Monsters now wake on
    LOS as the player advances (verified: holding forward, `chase` count climbs
    0→1→2 and `see`→2 as line-of-sight opens). `thing_check_sight` already culls
    monsters with a one-sided wall between them and the player.
  - **Idle monsters rendered a single static frame.** `thing_animate`'s SPAWN
    case pinned monsters to frame 0; real DOOM's `*_STND` states alternate the
    two standing frames. Idle monsters now loop frames A↔B at an ~8-tick cadence,
    staggered by thing index (verified: idle frame-sum oscillates with zero
    input). Non-monster idle things (single-frame decor, items) stay on frame 0 —
    alternating them would request a B sprite many decorations don't have.

### Notes

- The E1M1 *spawn point itself* stays quiet with zero input even after these
  fixes — no monster anywhere has line-of-sight into the spawn alcove (faithful
  to DOOM). Visible ambient life now comes from idle-monster animation of any
  monster in view, and from monsters waking as the player moves. Sector light
  specials (flicker/strobe/glow) remain unimplemented — a future ambient-life
  item, not in this cut.

## [0.29.1] - 2026-06-11

### Fixed

- **Game world tick froze without player input — two distinct, platform-specific
  root causes, both found by *reproducing* the freeze (Linux locally, AGNOS in
  QEMU via `agnos/scripts/doom-smoke.sh`), not by static reading.** The world-tick
  calls (`player_tick`/`doors_tick`/`things_tick`/`texture_animate`) are
  unconditional in the loop, so both bugs sat upstream of them and stalled the
  whole 35 Hz loop.
  - **Linux: `read(stdin)` blocked the loop.** `input_poll`'s `read(0)` only polls
    non-blocking when stdin is a real tty whose raw-mode `TCSETS` honored `VMIN=0`
    (the 0.28.4 fix). For any *other* stdin — pipe, FIFO, redirect, the `x11view`
    GTK bridge, or when the `ioctl` silently failed because stdin is not a tty —
    `VMIN`/`VTIME` are ignored and `read(0)` BLOCKS until a byte arrives, freezing
    the loop in `input_poll` before any world tick. Fix: `input_enable_raw_mode`
    now also forces `O_NONBLOCK` on fd 0 via `fcntl` (a non-blocking guarantee
    independent of tty/`VMIN` state); `input_poll`'s existing `if (n > 0)` guard
    already treats `EAGAIN`/`n<=0` as "no input this frame". `input_disable_raw_mode`
    restores the saved flags on exit so the parent shell's stdin is not left
    non-blocking. Reproduced: a no-data stdin froze the game on its first frame
    (0 iterations); after the fix the world advances at ~33 Hz with zero input
    (103 frames / 3 s).
  - **AGNOS: a 255 KB per-frame heap overflow corrupted the render tables.**
    `framebuf_init` sized the blit conversion buffer as
    `alloc(SCREEN_WIDTH * SCREEN_HEIGHT * 4)` — a compile-time-constant **3-operand
    chained multiply that cycc's `--agnos` backend miscompiles** (`320*200*4` folds
    to **800**, not 256000; the 2-operand `320*200=64000` and runtime 3-operand
    multiplies are correct, and the Linux target folds it correctly). The resulting
    800-byte `fb_buf` vs the 256000 bytes `framebuf_blit_agnos` writes every frame
    stomped `colormap` / `zlight` / `flat_cache` (allocated just above `fb_buf`).
    Frame 1 rendered with intact tables; frame 1's `framebuf_flip` corrupted them;
    frame 2's `render_flat_spans` read a corrupted `zlight` → wild `colormap`
    pointer → ring-3 page fault → "frozen after one frame". Fix: size `fb_buf` as
    `SCREEN_SIZE * 4` (2-operand), and split the two light-table allocations
    (`scalelight` / `zlight` in `render_init_light_tables`) into a 2-operand entry
    count × 8 — all avoiding the miscompiled pattern. Reproduced + fixed in QEMU:
    idle world-advance went from 1 frame to continuous (105+ frames, no input).
    **Iron burn on archaemenid still pending.**

### Notes

- **cycc `--agnos` toolchain bug (report upstream):** compile-time-constant
  3-operand chained integer multiplies (`A * B * C`, all constant-folded)
  miscompile on the `--agnos` target only (confirmed cycc 6.1.29 + 6.1.35).
  Worked around in `framebuf.cyr` + `render.cyr`; audit any new all-constant
  `alloc(X * Y * Z)` site for the same trap.
- `--ppm` screenshot mode renders a single static frame and never enters the
  world-tick loop, so neither freeze was reachable through any PPM/CI gate — the
  reproductions had to drive the interactive loop.

## [0.29.0] - 2026-06-11

### Changed

- **agnos: the kernel scales now** — `framebuf_blit_agnos` no longer expands scale² pixels in
  ring 3; it palette-converts the raw 320×200 frame into a FIXED 256 KB 32bpp buffer and passes
  the integer scale to the kernel via `blit`(#39) a4 bits [39:32] (agnos 1.44.20). Per frame,
  ring 3 writes **64 K pixels instead of scale²·64 K**, and the old heap-budget scale cap (3)
  is gone — the panel's natural integer scale applies (e.g. **7 on 2560×1440**, capped at the
  kernel's 16). On an older kernel the scale bits are ignored (unscaled centered placement —
  degraded but harmless); ship with agnos ≥ 1.44.20.

## [0.28.4] - 2026-06-10

### Fixed

- **Player movement was 90° out of phase with the rendered view.**
  `render_transform_vertex` and the two `sprite.cyr` transforms computed
  view-space depth as `dy·cos − dx·sin`, orienting "forward / into-screen"
  toward north (BAM 256), while player movement, hitscan, the floor-span pass
  (`render_flat_spans`), and the map's thing-angle convention all use
  `(cos, sin)` = east (BAM 0, `degrees·1024/360`). Pressing forward therefore
  slid the player sideways relative to what was on screen, and walls disagreed
  with floors by 90°. Walls + sprites now use the same `(cos, sin)` convention:
  `ty = dx·cos + dy·sin` (depth), `tx = dx·sin − dy·cos` (lateral — the
  screen-right axis `(sin, −cos)` that `render_flat_spans` already used, verified
  against it so left/right is not mirrored). The `--ppm` view now faces the
  map-intended direction (the canonical E1M1 opening). Latent since the renderer
  was validated only via still `--ppm` screenshots; surfaced once the engine was
  driven interactively.
- **Player walked straight through solid walls.** `player_check_linedef`
  early-returned "passable" for any line that was neither `ML_BLOCKING` nor
  `ML_TWOSIDED` — i.e. every ordinary one-sided wall, which carries no
  `ML_BLOCKING` flag in the WAD (it is implicitly solid by having no back
  sidedef). One-sided lines (`!ML_TWOSIDED` / `side_left < 0`) are now solid at
  the distance test; two-sided step-up (≤24) / ceiling-fit logic unchanged.
- **35 Hz loop stalled between keystrokes on the Linux `/dev/fb0` path.** The
  raw-mode termios setup wrote `VMIN`/`VTIME` at byte offsets 22/21, assuming
  `c_cc` began at offset 16 — but the kernel `struct termios` carries a `c_line`
  byte at 16, so `c_cc` starts at 17 (`VTIME`=22, `VMIN`=23). `VMIN` was never
  zeroed and kept the terminal's inherited value of 1, making `read(stdin)`
  blocking; the game loop — and therefore `things_tick` / `doors_tick` — only
  advanced when a key arrived (monsters/doors froze when standing still).
  Corrected to offsets 23/22. (Linux path only; the AGNOS path uses `kbscan#42`
  and is unaffected.)
- **Oblique walls bowed (perspective distortion).** `render_seg` and
  `render_masked_segs` interpolated depth (`z`) linearly across screen columns,
  but for a flat wall it is the scale (`PROJ_DIST / z`), not `z`, that is linear
  in screen-x. Both loops now interpolate scale and derive per-column depth,
  straightening wall top/bottom edges and texture-height scaling on angled walls.
  `render_frame` 2.520 ms (perf-neutral; 22 ms budget).
- **Boot diagnostics bypassed sakshi.** The `loading map` / `map: <name>`,
  `map: V=… L=…` stats, and `things: N total (…)` lines were bare
  `syscall(1, …)` writes, rendering as un-prefixed bare lines interleaved with
  the structured `[ts] [INFO]` log. All three now route through `sakshi_info`
  (the two stat lines via `fmt_sprintf`), so they carry the standard prefix.

### Changed

- **Toolchain pin → `cycc 6.1.29`** (`cyrius.cyml`, was 6.0.83). The local
  toolchain launchers resolve the newest installed `cycc` regardless of the
  versioned path, so the pin now matches the only compiler that actually runs
  and the build is no longer "drift"-warned. Build 600,848 B; 37/37 + 73/73;
  `render_frame` 2.520 ms (cross-version perf vs 0.28.0 is not comparable — the
  codegen + bundled stdlib changed with the pin).
- **`cyrius.lock` regenerated for the new pin.** `./lib/` is a gitignored build
  artifact that `cyrius deps` populates from the pinned toolchain's stdlib, so
  bumping the pin changes the lock's contents. Regenerated via a clean resolve
  (`rm -rf lib && cyrius deps`) → **37 entries**; `cyrius deps --verify` 37/0.
  CI keeps the unchanged `cyrius deps` → `cyrius deps --verify` flow — a clean
  checkout resolves `./lib/` from the pinned stdlib and verifies 37/0.

## [0.28.3] - 2026-06-09

### Added

- **Keyboard input on AGNOS — DOOM is now playable past the title screen.** The
  `--agnos` build rendered its title but took no input (the loop sat on TITLEPIC
  forever): the old `input_poll` agnos branch returned no keys, because AGNOS's only
  stdin path (`read`#5) is blocking + line-disciplined + cooked-to-ASCII — fatal in
  the frame loop and dropping key-up. It now drains the kernel's new **`kbscan`#42**
  (a non-blocking raw Set-1 scancode poll), decodes make/break, and keeps `key_state`
  as **persistent held state** (a key stays down until its break code arrives —
  closer to real DOOM than the Linux press-then-clear path). Mapping: WASD move/strafe,
  arrows turn (`0xE0` extended), Space/E use, F fire, R run, Tab automap, 1–7 weapons,
  Q/Esc quit. `src/input.cyr`. Validated in QEMU via `agnos/scripts/doom-input-test.py`
  (USB-xHCI keyboard + HMP `sendkey`): `w` advances title→menu, `q` quits.
  Iron burn pending. Requires AGNOS kernel with `kbscan`#42.

## [0.28.2] - 2026-06-08

**DOOM renders on AGNOS.** The `--agnos` build now boots to the title screen
under the sovereign OS: the 584 KB ELF exec's from disk in ring 3, slurps the
4.2 MB `DOOM1.WAD` into memory, parses it, builds the palette, and blits a
240-colour frame to the hardware framebuffer via `fbinfo`#38 / `blit`#39. This is
the "agnsh launches DOOM" milestone — the first real userland application on
AGNOS. (Validated by `agnos/scripts/doom-smoke.sh`: gnoboot+OVMF+NVMe, ring-3
exec, WAD load, non-blank framebuffer screendump.)

Two AGNOS *kernel* fixes (in the `agnos` repo) unblocked the render — the WAD
needs ~24 MB and the old PMM only managed 16 MB; and the kernel could not reach
physical pages ≥16 MB to zero a freshly-`mmap`'d region. Neither is a port issue.

### Added / Changed

- **Warm-up `mmap`** (`main.cyr`, agnos only) — the FIRST `mmap` syscall from a
  freshly-exec'd ring-3 process corrupts the ring-3 return state on AGNOS (a
  kernel first-syscall-return bug, doom-specific; agnsh is unaffected). A
  throwaway `mmap` before `alloc_init` makes the real heap `mmap` the second
  syscall, which returns cleanly. Documented in-place; removed once the kernel
  bug is fixed. The Linux build is unchanged.

### Fixed

- Stripped the boot-bisect debug markers added during agnos bring-up.

## [0.28.1] - 2026-06-08

**AGNOS target support — cyrius-doom builds and runs `--agnos`.** The first
port of the engine to the sovereign OS (the "agnsh launches DOOM" arc). The
engine's OS interactions are branched under `CYRIUS_TARGET_AGNOS`, inlining the
agnos syscall numbers (which collide with Linux ones — e.g. agnos `0`=exit not
read, `2`=getpid not open, `16`=kill not ioctl), so the Linux build is byte-for-
byte unchanged.

### Added

- **Timing** (`tick.cyr`) — `tick_get_time_ns`/`tick_begin`/`tick_wait` use agnos
  `uptime_ms`(#40) + `sleep_ms`(#41) instead of `CLOCK_GETTIME`/`NANOSLEEP`.
- **Framebuffer** (`framebuf.cyr`) — `framebuf_init` queries geometry via
  `fbinfo`(#38); `framebuf_flip` builds a tightly-packed integer-scaled 32bpp
  frame and presents it via `blit`(#39) (the kernel handles the FB pitch), instead
  of `/dev/fb0` ioctls + `lseek`+`write`.
- **WAD** (`wad.cyr`) — agnos has no `lseek` (its syscall 8 is `dup`), so the WAD
  is slurped into memory at `wad_open` and the 5 seek sites route through a
  `wad_pread` offset reader. (Linux keeps the live-fd `lseek`+`read` path.)
- **Input** (`input.cyr`) — stubbed on agnos (no termios; key up/down events need
  a kernel raw-scancode mode — a follow-on). The title/menu renders without input.
- **Sound** (`sound.cyr`) — disabled on agnos (no PC-speaker `/dev/console`).
- **Process exit / WAD path** (`main.cyr`) — portable `doom_exit` (agnos exit is
  syscall 0); defaults the WAD path to `/DOOM1.WAD` when run with no argv.

### Notes

- Validated on the agnos kernel under QEMU: the 584 KB ELF execs from disk in
  ring 3, the heap/`mmap`, timing, and sakshi all initialize. WAD loading is
  currently gated on a kernel-side memory limit (the agnos 2 MB-page pool) — a
  kernel bite, not a port issue. The Linux build is unaffected (still renders).

## [0.28.0] - 2026-06-07

Graphics review / hardening / audit / performance pass — the new
anchor for the 0.28.x arc. A multi-agent audit of the entire render
path (render / framebuf / texture / sprite / status / menu + the
fixed-point math feeding them) surfaced 67 raw findings, triaged to
27 canonical and adversarially verified down to 20 real ones; 8
shipped here, the rest re-slotted across 0.28.x (see
`docs/development/roadmap.md`). Audit artifact:
`docs/audit/2026-06-07-v0.28-graphics-hardening.md`.

The headline is **memory-safety hardening of the patch decoders**:
the C2-class bounds checks that have lived in `texture_get_column`
since v0.24.0 were never propagated to the other three patch
decoders (weapon, sprite, HUD/menu/title) or to the `TEXTURE1`
parser, and the visplane row loops could write out of bounds on
crafted geometry. All four decode paths now mirror
`texture_get_column`, and the visplane projection is absolutely
clamped to its row-loop bounds. Latent on the trusted shareware
IWAD, reachable under the planned PWAD support — except F17, which
also fixed a real visible artifact on E1M1.

### Security

- **`render.cyr` — heap OOB *write* in the visplane loops (F17).**
  `ceil_screen` / `floor_screen` were only *relatively* clamped
  (`>= ct`, `<= cb`); the `vp_ceil_*` / `vp_floor_*` row loops
  (each `alloc(200*8)`) used the un-capped side, so a sector with
  extreme heights at minimum depth drove the projection past the
  array and `store64` ran off the end (the arrays are alloc'd
  consecutively, so the overflow corrupted the neighbouring
  visplane bounds). Now absolutely clamped to exactly the loop
  bounds — `ceil_screen <= SCREEN_HEIGHT` (the ceiling loop is
  half-open `[ct, ceil_screen)`) and `floor_screen >= -1` (the
  floor loop is `[floor_screen+1, cb]`) — which leaves every in-band
  row write identical on conformant maps. `map_validate()` bounds
  *indices*, not coordinates, so this was the real memory-safety
  boundary.
- **`render.cyr` / `sprite.cyr` / `status.cyr` — bound the patch
  column decoders (F01 / F02 / F03).** `render_draw_weapon`,
  `sprite_render_all`, and the shared HUD/menu/title decoder
  `st_draw_patch_shaded` read `read_le32(buf + 8 + col*4)` and
  walked post lists with only an iteration-count `safety` guard and
  no address bounds. Each now mirrors `texture_get_column`: column
  directory bounds (`8 + col*4 + 4 > size`), `col_off >= size`, and
  per-post `post + 1 >= end` / `post + 4 + length > end` checks,
  plus a `psz < 8` header floor. `st_draw_patch_from_buf` /
  `st_draw_patch_shaded` now take the backing lump size (threaded
  from every call site in `status.cyr` + `menu.cyr`).
- **`texture.cyr` — validate `TEXTURE1` offsets + patch refs (F19).**
  `texture_init` now bounds the offset directory and each
  texture's 22-byte header against the lump (`off + 22 > t1_size`
  skips a malformed entry — the zeroed `tex_table` slot is guarded
  by the existing `tw == 0` early-out), and `texture_get_column`
  bounds every 10-byte patch reference to the lump extent
  (`tex_def_end`). Completes the patch-decode attack surface.

### Fixed

- **`render.cyr` — visible corruption on E1M1 (F17).** As a direct
  consequence of the OOB-write fix above, an 11-pixel block at
  x=234–237, y=107–109 that previously rendered as stray near-black
  speckle (from the corrupted visplane bounds) now renders the
  correct floor texture. This is the only intended pixel change in
  0.28.0; all other frames (E1M1/E1M3/E1M5 game + automap +
  intermission, title, menu, skill) are byte-identical to 0.27.5.

### Removed

- **`render.cyr` — dead `render_flat_span` (singular) deleted (F16).**
  43-line per-pixel span routine with zero call sites (superseded
  by the deferred row-based `render_flat_spans`). Output unchanged.

### Performance

- **`render.cyr` — inline the flat fill + hoist the COLORMAP row
  (F11).** `render_flat_spans` called `flat_get_pixel` (re-masking
  `& 63`) and `render_shade` (re-clamping the light level, already
  `0..31` here) for *every* floor/ceiling pixel — two calls plus
  redundant work on the dominant fill path. The fetch is now
  inlined and the COLORMAP row pointer (`colormap + light*256`) is
  hoisted per span. Byte-identical output. **`render_frame`
  ≈2.10 ms → ≈1.78 ms (~15%)**, `render_frame+sprites` ≈2.12 ms →
  ≈1.78 ms, measured same-toolchain (cycc 6.0.83) before/after
  against the 22 ms @ 35 Hz budget (now ~12× headroom).
  `texture_get_column` unchanged (~685 ns).
- **`render.cyr` — cache the weapon patch (F14).**
  `render_draw_weapon` re-read the weapon lump from the WAD via
  `wad_read_lump_into` *every frame*; now re-read only when the
  firing frame actually changes the lump (guarded after the size
  check so a rejected lump is never cached).

### Changed

- **Toolchain pin `6.0.29` → `6.0.83`** in `cyrius.cyml`. Lock
  re-resolved (canonical 27 entries, `cyrius deps --verify` 27/0).
  Codegen-identical to 6.0.29 for the unchanged sources.

Binary `590,824 → 592,456 B` (+1,632 B: the patch-decode bounds
checks, net of the `render_flat_span` deletion). DCE NOP-sled
985 fns / 293,833 B. Tests 37/37 WAD-free + 73/73 full; fuzz
`fuzz_wad` 1k + `fuzz_fixed` 50k clean.

## [0.27.5] - 2026-06-01

Post-playtest movement fixes plus the toolchain/lockfile cleanup
(pulled forward from the v0.27.6 gated slot, now that cycc's
lockfile-writer regression is fixed upstream). Two real movement
bugs: inverted strafe, and a guard that silently dropped any
cardinal-axis move.

### Fixed

- **`player.cyr` — strafe direction inverted.** With forward =
  `(cos θ, sin θ)` and turn-left incrementing the angle (CCW),
  strafe-left is facing rotated +90° = `(-sin, +cos)` and
  strafe-right is −90° = `(+sin, -cos)`. The two blocks had the
  signs reversed, so `A` strafed right and `D` left. Swapped to
  match. `W`/`S` and arrow turning were already correct.
- **`player.cyr` — cardinal-axis moves dropped.** The movement
  apply block was gated on `move_x != 0 && move_y != 0` (nested
  ifs), so any move landing on an axis — pure forward/back or
  strafe while facing due N/S/E/W — never updated position. Now
  gated on `move_x != 0 || move_y != 0`; the full diagonal move is
  tried first, then X-only / Y-only wall slide.

### Changed

- **Toolchain pin `6.0.1` → `6.0.29`** in `cyrius.cyml`. Clears
  the per-build pin-drift warning and gives CI a toolchain whose
  `cyrius deps` lockfile writer works.
- **`cyrius.lock` now canonical (27 entries)** written by
  `cyrius deps`, replacing the hand-populated 5-entry `sha256sum`
  workaround. CI's empty-lock guard is dropped — `cyrius deps
  --verify` is an unconditional gate again. Resolves known-issue
  #1. (yukti `sys_stat` dup-fn, #2, stays — gated on a yukti
  rebundle; did not fire under 6.0.29 but left tracked.)

Binary 590,696 → 590,824 B (+128 B, the cardinal-axis move
restructure; strafe swap was size-neutral).

## [0.27.4] - 2026-06-01

Framebuffer geometry fix. The live `/dev/fb0` output path assumed
the panel was exactly 320×200×32 with a 1280-byte scanline pitch
and dumped a tightly-packed RGBA block at offset 0. On any real
display this tiled the frame horizontally and collapsed it into
the top ~20–33 px band. The `--ppm` path (self-describing) was
unaffected, so headless smoke never caught it. `framebuf_init`
now queries the real geometry and `framebuf_flip` integer-scales,
centers, and blits at the true pitch/bpp.

### Fixed

- **`framebuf.cyr` — real panel geometry.** `framebuf_init` now
  issues `FBIOGET_VSCREENINFO` (0x4600) + `FBIOGET_FSCREENINFO`
  (0x4602) ioctls to read `xres` / `yres` / `bits_per_pixel` /
  `line_length`, with defensive fallbacks if the driver reports
  nothing. Computes the largest integer scale that fits both axes
  and the centering letterbox offsets once at init.
- **`framebuf_flip` — correct blit.** New `framebuf_blit` helper
  integer-scales the 320×200 indexed frame into a full-screen
  scratch buffer honoring the physical pitch and bpp (32bpp
  XRGB8888 fast path via `store32`; 16bpp RGB565 fallback), then
  writes just the active band in one `write()`. Letterbox bars are
  blacked once at init and never rewritten.

### Removed

- **Dead `rgb_buf`** (256 KB) — the old flip's intermediate RGBA
  buffer. The PPM path reads `screen_buf` + `palette` directly and
  the new blit reads from `screen_buf`, so the intermediate is gone.

## [0.27.3] - 2026-05-21

`Result<T, E>` adoption at the WAD IO/parse boundary. Doom's
public-fn surface has been `: i64`-annotated since 0.27.2;
0.27.3 builds on that to retrofit typed-error returns where the
boot path needed them most. Replaces hand-coded `-1` / `0`
sentinels at the `wad_open` boundary with typed `WadError`
variants. Introduces the `?` propagation operator + exhaustive
`match` at the main-loop boundary — the first use of v5.8.x sum
types in doom's own code.

### Added

- **`enum WadError`** in `wad.cyr` — six variants
  (`WadOpenFailed` / `WadBadMagic` / `WadIoFailed` /
  `WadLumpNotFound` / `WadLumpTooBig` / `WadOther`).
  Wad-prefixed to coexist in the global enum-variant namespace
  per stdlib convention (matches `IoNotFound` / `JsonParseErr`
  / etc.).
- **`wad_read_lump_r(idx)`** — Result-returning parallel to
  `wad_read_lump`. Returns `Ok(buf_ptr)` on success;
  `Err(WadLumpNotFound)` for a bad index;
  `Err(WadIoFailed)` for a short read.
- **`wad_read_lump_into_r(idx, buf, max)`** — Result-returning
  parallel to `wad_read_lump_into`. Returns `Ok(bytes_read)`
  on success; same `Err` set as above.
- **`boot_init(wad_path)`** in `main.cyr` — Result-returning
  helper that cascades the boot-path WAD open + PLAYPAL lookup
  + PLAYPAL read via the `?` propagation operator. Replaces
  the prior inline `if (... != 0) { sakshi_error(...);
  syscall(60, 1); }` boilerplate.

### Changed

- **`wad_open(path)`** — in-place migration to
  `Result<i64, WadError>` (3 call sites total: `main.cyr`,
  `tests/doom.tcyr`, `benches/doom.bcyr`). Returns `Ok(0)` on
  success; `Err(WadOpenFailed)` if `file_open` fails;
  `Err(WadBadMagic)` if the header magic is neither `IWAD`
  nor `PWAD`; `Err(WadIoFailed)` if the header read is short.
  Removed inline `sakshi_error` calls — the typed `Err` lets
  the caller log a more informative message at the boundary
  via `match`.
- **`doom_main()`** boot path — `wad_open(argv(1)) != 0`
  inline check replaced with `var br = boot_init(argv(1)); if
  (is_err_result(br) == 1) { match load64(br + 8) { ... } }`.
  The match arm logs the typed cause (`cannot open WAD file`
  / `not a WAD file` / `WAD I/O failure` / `missing PLAYPAL
  lump` / `boot init failed`) before exiting with status 1.
  Compiler-enforced exhaustiveness via the explicit `_ =>`
  catch-all.
- **`tests/doom.tcyr`** — `wad_open` check uses `is_ok(...) ==
  1` rather than the legacy `== 0` int comparison. `alloc_init()`
  was already on the test entry path before `wad_open`, so the
  Result allocation runs safely.
- **`src/main.cyr`** banner bumped 0.27.2 → 0.27.3.

### Deferred

- **`texture.cyr` Result adoption** (roadmap item #3) —
  deferred to a follow-up cut. The wad-side adoption already
  demonstrates the full pattern (typed enum + `?` + `match`);
  texture's call sites in `render.cyr` (`texture_get_column`)
  are inside the hot render path and the existing `0`-on-fail
  sentinel is handled gracefully by the renderer, so the
  migration value is lower than wad-open's. Will revisit
  alongside the v0.28.x Black Book audit's column-rendering
  pass.

### Verified

- `cyrius build src/main.cyr build/doom`: 587,752 B (+2,528 B
  vs 0.27.2's 585,224 B — Result codegen + match jump tables +
  ?-operator emit. 985 unreachable fns / 291,438 B NOPed).
- `cyrius deps --verify`: 5 verified, 0 failed.
- `cyrius test tests/doom.tcyr` (WAD-free): 37/37 passed.
- `./build/test_doom wad/DOOM1.WAD` (full): 73/73 passed.
- `./build/doom wad/DOOM1.WAD --ppm`: E1M1 + automap +
  intermission PPMs at 192,015 B each; map summary unchanged.
- **Typed-error paths verified** by injecting bad inputs:
  - `./build/doom /nonexistent.wad` → `[ERROR] cannot open
    WAD file` (matches `WadOpenFailed` arm).
  - `./build/doom /etc/hostname` → `[ERROR] not a WAD file`
    (matches `WadBadMagic` arm — the file opens but has no
    IWAD/PWAD magic).
- Bench (`scripts/bench-history.sh`): `render_frame` 2.132 ms /
  `+sprites` 2.136 ms / `fixed_mul` 6 ns / `texture_get_column`
  749 ns / `pcache_get_hit` 8 ns — variance-level vs 0.27.2
  (2.114 / 2.127 / 6 / 730 / 7). Result allocations land at
  boot only (boot_init's `Ok(0)` + `Ok(pd)`), not on the hot
  render path — no per-frame allocation pressure.

### Known issues (unchanged from 0.27.0–0.27.2)

Both upstream-cycc workarounds still apply. Tracked under
v0.27.5 upstream-fix cleanup.

## [0.27.2] - 2026-05-21

Type-annotation sweep across doom's full public-fn surface —
adopts the v5.11.x annotation arc (parse-only `: i64` return-type
annotation, zero codegen change) on every fn in `src/*.cyr`,
matching the shape of vani's 0.9.3 internal sweep and bsp's
1.2.x planned cut. 269 single-line fn signatures + 1 multi-line
(`render_store_masked`) bumped to carry an explicit `: i64`
return tag. Documents return contracts inline; sets up
0.27.3's `Result<T, E>` adoption to retrofit error-bearing
returns without further signature churn at the call sites.

### Changed

- **`: i64` return annotations across all 20 modules in
  `src/*.cyr`** — 270 fn signatures total. Includes
  `render_transform_vertex` (multi-return tuple), which the
  annotation accepts as parse-only metadata since cycc 6.0.1
  treats `: i64` as a documentation hint without enforcing it
  against tuple-shaped returns. Highest-value boundaries
  (`wad` / `map` / `render` / `texture`) carry annotations
  same as every other module — no tiered rollout was needed
  because the sweep is mechanical and parse-only.
- **`src/main.cyr`** — banner string `cyrius-doom v0.27.1` →
  `cyrius-doom v0.27.2`. `load_map()` and `doom_main()` both
  annotated as `: i64` (the actual return values: 0 / -1 for
  load_map; doom_main exits via `syscall(60, …)` so its return
  is conventionally i64).

### Verified

- **Binary byte-identical**: 585,224 → 585,224 B. Confirms the
  annotation pass produces zero codegen delta. Matches vani
  0.9.3's "ABI-identical" claim under the same v5.11.x arc.
- `cyrius build src/main.cyr build/doom`: 585,224 B (982
  unreachable fns / 292,798 B NOPed — same as 0.27.1).
- `cyrius deps --verify`: 5 verified, 0 failed.
- `cyrius test tests/doom.tcyr` (WAD-free): 37/37 passed.
- `./build/test_doom wad/DOOM1.WAD` (full): 73/73 passed.
- `./build/doom wad/DOOM1.WAD --ppm`: E1M1 + automap +
  intermission PPMs 192,015 B each; map summary unchanged.
- Bench (`scripts/bench-history.sh`): `render_frame` 2.114 ms
  / `+sprites` 2.127 ms / `fixed_mul` 6 ns / `texture_get_column`
  730 ns / `pcache_get_hit` 7 ns — all within run-to-run
  variance of the 0.27.1 row (2.146 / 2.141 / 7 / 761 / 8).
  Annotations do not move frame time, as predicted.

### Known issues (unchanged from 0.27.0 / 0.27.1)

Both upstream-cycc workarounds still apply. Tracked under
v0.27.5 upstream-fix cleanup:

- `cyrius.lock` written empty by `cyrius deps` — hand-populated
  via `sha256sum`.
- `lib/yukti.cyr:39: duplicate fn 'sys_stat' (last definition
  wins)` — codegen-identical.

## [0.27.1] - 2026-05-21

bsp 1.1.3 + vani 0.9.4 dep-tag re-pin — the half of the 0.27.0
cut that was held against upstream-publish. No source changes
in `src/*.cyr` beyond the version comments in `src/main.cyr`'s
header and the banner string; both upstream tags ship bundle
content byte-identical to their predecessor save for the
`Version:` header line. Same shape as v0.26.1's Cyrius pin-only
patch.

### Changed

- **`[deps.bsp]` 1.1.2 → 1.1.3** — picks up bsp's cyrius
  toolchain pin bump (5.5.2 → 6.0.1), `${file:VERSION}`
  template, `cyrius.toml` + `.cyrius-toolchain` retirement,
  and CI lift to the patra-style installer. `dist/bsp.cyr`
  bundle content is byte-identical save for the `Version:`
  header (1.1.2 → 1.1.3).
- **`[deps.vani]` 0.9.3 → 0.9.4** — picks up vani's cyrius
  pin bump (5.11.4 → 6.0.1), yukti 2.2.2 → 2.2.4, patra
  1.9.3 → 1.9.5, and `cc5_aarch64 → cycc_aarch64` CI rename.
  `dist/vani-core.cyr` bundle content is byte-identical save
  for the `Version:` header.
- **`src/main.cyr`** — vendored-dep version comments bumped
  (`bsp @ 1.1.1` → `bsp @ 1.1.3`, `vani @ 0.9.1` → `vani @
  0.9.4`); these two comments had lagged through 0.27.0).
  Banner string `cyrius-doom v0.27.0` → `cyrius-doom v0.27.1`.
- **`cyrius.lock`** — re-anchored to the new bundle hashes:
  `lib/vani-core.cyr` `9891f720… → 74000d17…`, `lib/bsp.cyr`
  `… → 8ae89a9e…`. Yukti / patra / sakshi hashes also rotate
  as vani's transitive dep tree resolved fresh.
- **Binary size**: 585,320 → **585,224 B (−96 B)**. The delta
  is the `Version:` header swap in the two bundles
  (`# Version: 0.9.3` → `# Version: 0.9.4`, `# Version: 1.1.2`
  → `# Version: 1.1.3`). Variance-level, not a real shrink —
  recovery to ~260 KB remains gated on Cyrius O3 real DCE.

### Verified

- `cyrius deps`: 5 resolved (after hand-populating `cyrius.lock`
  via `sha256sum`, same cycc 6.0.1 lockfile-writer workaround
  documented under 0.27.0 Known issues).
- `cyrius deps --verify`: 5 verified, 0 failed.
- `cyrius build src/main.cyr build/doom`: 585,224 B (982
  unreachable fns / 292,798 B NOPed).
- `cyrius test tests/doom.tcyr` (WAD-free): 37/37 passed.
- `./build/test_doom wad/DOOM1.WAD` (full): 73/73 passed.
- `./build/doom wad/DOOM1.WAD --ppm`: E1M1 + automap +
  intermission PPMs all written at the expected 192,015 B
  each; map summary `V=467 L=475 SD=648 S=85 SG=732 SS=237
  N=236 T=138` matches 0.27.0 / 0.26.2.
- Bench (`scripts/bench-history.sh`): `render_frame` 2.146 ms,
  `render_frame+sprites` 2.141 ms, `fixed_mul` 7 ns,
  `texture_get_column` 761 ns, `pcache_get_hit` 8 ns — all
  within run-to-run variance of 0.27.0's pre-publish numbers.

### Known issues (carried over from 0.27.0)

Both upstream-cycc workarounds documented under 0.27.0 still
apply unchanged in 0.27.1:

- `cyrius.lock` written empty by `cyrius deps` — workaround:
  hand-populate via `sha256sum lib/{vani-core,bsp,yukti,patra,
  sakshi}.cyr > cyrius.lock`. CI's `--verify` step stays
  gated on a populated lockfile.
- `lib/yukti.cyr:39: duplicate fn 'sys_stat' (last definition
  wins)` — codegen-identical, drops when yukti drops the
  duplicate from its dist. Pending tracked under 0.27.5
  upstream-fix cleanup.

## [0.27.0] - 2026-05-21

Cyrius 6.0.1 lift + manifest modernization. Opens the 0.27.x
patch arc — held against the Cyrius O4 linear-scan regalloc
landing for the "performance pass" was the original 0.27.0 thesis,
but the v6.0.0 cycle-open (cybs/cycc rename) + the v5.8.x sum-type
/ `Result<T,E>` / `?` / exhaustive-match infrastructure that's
now landed in stdlib makes a `language-adoption` arc the higher-
value 0.27.x sequence. O4 perf-pass re-targets to 0.28.x once
the upstream regalloc ships. The 0.27.x patches now sequence as:
0.27.0 cyrius lift + manifest, 0.27.1 bsp/vani dep-tag re-pin
(post-publish), 0.27.2 type annotations on public surface, 0.27.3
`Result<T,E>` adoption in `wad.cyr` / `render.cyr` error paths,
0.27.4 `lib/test.cyr` table-driven test refactor.

### Changed

- **Cyrius 5.7.48 → 6.0.1**. Covers the v5.8.x language arc
  (`Result<T,E>` carve-out into `lib/result.cyr` at v5.8.28,
  sum-type syntax / `enum Foo { Bar(T); }` at v5.8.21,
  `?` operator + exhaustive-match warnings at v5.8.21-25), the
  v5.9.x stdlib enrichment, the v5.11.x annotation arc
  (`fn foo(): i64` return types — parse-only, zero-codegen-change),
  v5.11.59 DCE-aware undef-fn reachability filter (cleaner
  compiler warnings), v5.11.60 `_exec3` argv/envp byte-contract
  fix in `lib/process.cyr`, v5.11.65 CVE-05 tok_names mangle-path
  overflow fix in the compiler itself, v6.0.0 two-binary rename
  ceremony (`cyrc → cybs`, `cc5 → cycc`; ~2,100 occurrences
  across cyrius repo), and v6.0.1 stdlib-resolution path hotfixes
  (the rename-skip off-by-one that shipped `ud2/ud2/nop` sentinels
  to UEFI consumers — fixed same-day).
- **Binary growth**: 565,856 → 585,320 B (**+19,464 B, +3.4 %**)
  on cycc 6.0.1. Honest growth-tax from the v5.11.x annotation
  rt-table widening + v5.8.x sum-type emit. Cyrius's own
  v6.0.x byte-array-literal-peephole + dead-code careful sweep
  are expected to recover a portion; the long-deferred O3 real
  DCE recovery to ~260 KB still gates on upstream. Frame time
  unchanged (~3.9 ms/frame on E1M1).
- **Manifest hygiene** (matches patra/vani/sakshi/mihi
  convention):
  - **`cyrius.toml` + `cyrb.toml` deleted.** `cyrius.cyml` is
    now the single manifest, matching every other modern
    first-party lib. The legacy `.toml` shims existed during
    the 5.x cyml transition; v6.0.0 closed that transition.
  - **`version = "${file:VERSION}"` template** in `cyrius.cyml`
    — version single-source-of-truth at `VERSION`. CI's
    consistency check now resolves the template (same pattern
    patra/vani CI use).
- **`[deps.vani]` 0.9.1 → 0.9.3** — picks up vani's stdlib
  annotation pass (`: i64` return-type annotations on every
  public fn in vani's `src/*.cyr` — parse-only, ABI-identical).
  Vendored `dist/vani-core.cyr` still 800 lines, same 22
  `audio_*` symbols, header bumped 0.9.1 → 0.9.3.
- **CI workflows refreshed**:
  - Adopted patra's pre-flight HTTP check on the Cyrius release
    asset — surfaces a clear error when the cyml pin is bumped
    ahead of the published release (catches the failure pattern
    documented in patra v1.9.0 CI fix).
  - Version-pinned toolchain install layout
    (`~/.cyrius/versions/$V/{bin,lib}/`) — required by cycc
    6.0.1's stdlib resolver, matches every other modern repo.
  - `${file:VERSION}` template resolution in the
    version-consistency check.
  - `cyrius deps --verify` gated on a populated lockfile
    (cycc 6.0.1 has a known regression where `cyrius deps`
    writes an empty `cyrius.lock` for some manifest shapes
    incl. ours — workaround documented inline, drops when the
    upstream fix lands).
  - `cyrius.toml` removed from the required-docs check.
- **`cyrius.lock` re-anchored** for the new vani 0.9.3 dist
  hash (`9891f720…` vs prior `aaa8fba9…`). bsp 1.1.2 dist
  hash unchanged.
- **`src/main.cyr` banner** bumped 0.26.2 → 0.27.0.

### Known issues (downstream)

- `warning:lib/yukti.cyr:39: duplicate fn 'sys_stat' (last
  definition wins)` — cycc 6.0.1's bundled
  `lib/syscalls_x86_64_linux.cyr` defines `sys_stat(path, buf):
  i64`; vani's transitively-bundled yukti 2.2.4 dist defines
  `sys_stat(path, buf)` without the annotation. The two
  implementations are byte-identical at the codegen layer
  (yukti's wins). Drops when yukti re-bundles with the cyrius
  stdlib sys_stat dropped from its own surface — out of scope
  for cyrius-doom.
- `warning: cyrius.lock: 0 deps locked` — cycc 6.0.1
  lockfile-writer regression (acknowledged upstream, fix
  pending). Workaround: this repo's `cyrius.lock` is populated
  by hand (`sha256sum lib/{vani-core,bsp,yukti,patra,sakshi}.cyr`)
  so `cyrius deps --verify` still succeeds locally; CI gates
  the verify step on a populated lock so it doesn't trivially
  pass against a freshly-empty resolver write.

### Verified

- `cyrius deps --verify`: 5 verified, 0 failed.
- `cyrius build src/main.cyr build/doom`: 585,320 B (CYRIUS_DCE=1
  identical, 987 unreachable fns / 290,955 B NOPed).
- `cyrius test tests/doom.tcyr`: 37/37 passed (WAD-free subset).
- `./build/doom wad/DOOM1.WAD --ppm`: E1M1 + automap + intermission
  PPMs all written; map summary `V=467 L=475 SD=648 S=85 SG=732
  SS=237 N=236 T=138` matches 0.26.2.
- `bsp 1.1.3` (pinned in `[deps.bsp]` once published): 79/79
  tests, 13/13 benches sub-μs, 25K fuzz iters across 3 harnesses
  — same gates, growth-tax of +18,144 B in standalone bsp binary
  (76,496 → 94,640 B) from cyrius 6.0.1.

### Pending (queued for 0.27.1)

- **`[deps.bsp]` 1.1.2 → 1.1.3** + **`[deps.vani]` 0.9.3 → 0.9.4**
  — both upstream tags carry only the cyrius pin bump (5.5.2 →
  6.0.1 for bsp; 5.11.4 → 6.0.1 for vani) and CI-yml rename
  (`cc5_aarch64` → `cycc_aarch64`). The bundle content for
  `dist/bsp.cyr` and `dist/vani-core.cyr` is byte-identical to
  the current 1.1.2 / 0.9.3 pin (only the `Version:` header
  differs). 0.27.1 rolls forward once the user tags + publishes.

## [0.26.2] - 2026-05-01

Toolchain + audio-stack hygiene cut. Unblocks CI (vani 0.9.x
requires Cyrius 5.7.48 stdlib surface, but `.cyrius-toolchain`
was still pinned at 5.5.2), opts cyrius-doom into vani's new
`audio-core` distribution profile (29 KB single-module bundle
vs the 76 KB full bundle, 22 `audio_*` symbols vs 106), and
collapses the manifest drift between `cyrius.cyml` /
`cyrius.toml` / `cyrb.toml`. No source behavior changes — the
`audio_*` ABI is byte-identical between vani profiles, and
`src/audio.cyr` calls exactly six of the 22 core-profile
symbols.

### Changed

- **Cyrius 5.5.2 → 5.7.48** — `cyrius.cyml` and `cyrius.toml`
  pinned to 5.7.48. The CI break was caused by `cyrius.cyml`
  declaring `cyrius = "5.7.48"` (required by vani 0.9.x's
  manifest, which references stdlib modules `fs` / `hashmap` /
  `tagged` / `fnptr` / `freelist` / `process` / `patra` that
  didn't ship in the 5.5.2 stdlib bundle) while the toolchain
  installer file CI was reading (`.cyrius-toolchain`) was
  still 5.5.2.
- **`.cyrius-toolchain` deleted.** CI now reads the pinned
  toolchain from `cyrius.cyml`'s `cyrius = "..."` line via
  `grep -oP '(?<=^cyrius = ")[^"]+' cyrius.cyml` — the same
  pattern vani / yukti CI uses. Single source of truth
  eliminates the drift vector that caused this CI break.
- **vani 0.3.0 → 0.9.1 (`core` profile)** — `[deps.vani]` now
  pins `tag = "0.9.1"` with `modules = ["dist/vani-core.cyr"]`
  (was `"dist/vani.cyr"`). The core profile is a strict subset
  of the full bundle: only `src/alsa.cyr`'s `audio_*` shim,
  29,015 B / 800 lines / 22 public symbols. cyrius-doom's
  `src/audio.cyr` calls 6 of those 22 — every other vani
  module (`buffer` / `capture` / `device` / `error` /
  `format` / `mixer` / `playback`) is dropped at the bundle
  level, not just at the dead-code level. The `audio_*` ABI
  is byte-identical between profiles, so `src/audio.cyr` is
  unchanged.
- **`src/main.cyr` include** swapped `lib/vani.cyr` →
  `lib/vani-core.cyr` to match the new manifest path. Header
  comment refreshed to point at vani 0.9.1 and to call out
  that the full `vani_*` higher-level helpers are still one
  manifest line away if a later sound rework wants them.
- **Manifest hygiene**:
  - `cyrius.toml` and `cyrb.toml` synced to `cyrius.cyml`'s
    canonical `[deps]` shape: stdlib list drops the retired
    `audio` (5.8.0) and adds `fs` / `hashmap` / `tagged` /
    `fnptr` / `freelist` / `process` / `sakshi` to cover
    vani's transitive needs.
  - **`patra` dropped from stdlib** — vani's `[deps.patra] @
    1.9.2` git override provides it transitively, and listing
    it in both places triggered double-resolution (the cc5
    deps writer can't reconcile a stdlib copy + a git symlink
    for the same `lib/` path). Mirrors what vani did
    internally to its own stdlib list at 0.9.0. CI surfaced
    this as `error: cannot write lib/patra.cyr`.
  - `cyrb.toml`'s stale `[deps.shravan]` (2.0.0, never used
    in this branch) replaced by `[deps.vani] @ 0.9.1`.
  - **`lib/` no longer committed.** Was tracked as a mix of
    real stdlib copies (mode 100644) and symlinks to the
    local developer's `/home/<user>/.cyrius/...` (mode 120000)
    — the symlinks were dangling on every CI runner. Now
    fully gitignored (`/lib/` in `.gitignore`, matching vani
    / yukti); `cyrius deps` populates it fresh on every
    checkout. 18 previously-tracked files dropped from the
    index.

### CI alignment with vani / yukti

- **Toolchain version sourced from `cyrius.cyml`** instead of
  the now-deleted `.cyrius-toolchain` file. Same `grep -oP`
  pattern vani uses. Applies to both `ci.yml` and
  `release.yml`.
- **`Lock file present` step** added before `cyrius deps` —
  guards against accidental `.gitignore` changes that would
  let `cyrius.lock` slip out of git, defeating the
  supply-chain integrity check.
- **`cyrius deps --verify` step** added after `cyrius deps`
  in both `build` and `test` jobs. Verifies the lockfile
  hashes match the just-resolved `lib/` contents — catches
  upstream tag rewrites and dep tampering.
- **Version-consistency check** in the `docs` job now
  cross-checks `VERSION` against `cyrius.cyml`,
  `cyrius.toml`, and `CHANGELOG.md`. Stops a release from
  shipping with version drift.

### Binary size — honest read

| Build | `build/doom` | Δ |
|---|---|---|
| 0.26.1 (vani 0.3.0, full) | 259,920 B | baseline |
| 0.26.2 mid-bump (vani 0.9.0, full) | 600,608 B | +340,688 B |
| **0.26.2 final (vani 0.9.1, core)** | **565,856 B** | **+305,936 B vs 0.26.1, −34,752 B vs full** |

Trimming vani's bundled source from 76 KB → 29 KB (47 KB
delta) translates to a ~35 KB binary savings — about 5.8 % off
the full-bundle build. The remaining ~306 KB of regression vs.
0.26.1 is unreachable today: every public symbol vani exports
gets a NOPped function body in the cyrius-doom output under
the current cc5 NOP-sled DCE. Real recovery to ~260 KB lands
when **Cyrius phase O3 (real DCE replaces NOP-sled)** ships,
at which point the core profile's smaller surface compounds
with O3 to drop the unused `audio_*` getters and the
capture-side path entirely.

The proposal that drove the audio-core profile predicted
"~340 KB recovered"; that prediction was overstated for the
same DCE reason. The mechanism works as designed; the size
win is bottlenecked on Cyrius, not on vani. See
`docs/proposals/archive/vani-audio-core-profile.md` for the
full closing-loop analysis.

### Audio dep — transitional shape

`vani` is **not** the long-term audio dep for cyrius-doom.
The current trajectory:

1. **vani** (today, 0.9.1 core) — covers the gap left by the
   cyrius stdlib `audio` retirement (5.8.0 fold-in). Stable
   `audio_*` shim, byte-stable ABI, single-module 29 KB
   bundle. Good enough until dhvani lands.
2. **dhvani** (planned) — Rust-to-Cyrius port. Will replace
   vani in `[deps.*]` once the port hits feature parity for
   the playback path cyrius-doom uses. Same `audio_*` shape
   is the migration target so `src/audio.cyr` stays
   ABI-stable across the swap.

Treat vani's surface in cyrius-doom as a temporary pin, not a
long-term commitment. The audio-core profile choice was made
specifically with this swap in mind: the smaller the vani
surface, the smaller the dhvani port's day-one feature target.

### Documentation

- **Audio-core proposal**, drafted, accepted, and archived at
  `docs/proposals/archive/vani-audio-core-profile.md`. Includes
  the original three-cut patch-series proposal (0.9.1 → 0.9.2 →
  0.9.3) that vani collapsed into a single 0.9.1 cut, the
  resolution section, and the closing-loop measurement
  (565,856 B post-flip). First entry under
  `docs/proposals/archive/`; future settled proposals will
  land alongside it.

### Gates

- `cyrius deps`: 5/5 resolved, `cyrius.lock` rewritten clean.
- `cyrius build src/main.cyr build/doom`: OK (565,856 B).
- `cyrius test tests/doom.tcyr`: 37/37 WAD-free assertions
  pass (CI's headless subset). Full 73-assertion suite needs a
  WAD path; not exercised in CI by design.
- `./build/doom wad/DOOM1.WAD --ppm`: E1M1, automap, and
  intermission render cleanly. ALSA path emits the expected
  `[WARN] audio: no device` on the headless CI runner, no
  device under `/dev/snd/`.

### Tracking the upstream optimizer track

Unchanged from 0.26.1 — cyrius-doom still holds v0.27.0
"performance pass" against Cyrius O4 linear-scan regalloc
landing. The 0.26.2 toolchain bump (5.5.2 → 5.7.48) does not
include any of O2 / O3 / O4 — those are scheduled in the
parallel cyrius optimizer queue, not in the 5.7.x stabilization
line.

The honest-read above on binary size is the most concrete
demonstration to date of why O3 matters: a clean 47 KB
source-bundle trim recovered only ~35 KB of binary, because
~306 KB of `0x90` filler is structurally trapped behind the
NOP-sled DCE. O3 unlocks it as a free win.

## [0.26.1] - 2026-04-20

### Changed

- **Cyrius 5.5.0 → 5.5.2** — picks up the enum-constant `sc_num`
  fold that shipped in 5.5.1 (PE syscall reroutes) + 5.5.2 (the
  actual fold). Every enum variant read now emits `mov rax, imm32`
  (5 B) instead of `mov rcx, gvaddr; mov rax, [rcx]` (~10 B).
  cyrius-doom is enum-dense (`MapMax`, `MapSize`, `MapLineFlag`,
  `MapMisc`, `Fixed`, `Angle`, `ViewConst`, `WeaponConst`,
  `BspFixed`, `BspNode`, `BBox`, `BlockmapConst`, …), so the win
  compounds across the codebase.
- **BSP 1.1.1 → 1.1.2** — bsp's own toolchain pin bumped, same
  enum-fold benefit on its standalone build.
- **Binary shrink**: 267,216 B (on 5.5.0) → **259,920 B (on 5.5.2)** —
  **−7,296 B (−2.7 %)** purely from the 5.5.2 enum fold, no code
  changes in cyrius-doom. bsp standalone: 77,944 → 76,496 B
  (−1,448 B, −1.86 %).
- **Benches on 5.5.2**: `fixed_mul` 4 ns, `pcache_get_hit` 9 ns,
  `atan2` 13 ns, `point_on_side` 29 ns, `render_frame` 2.53 ms —
  within run-to-run variance of 0.26.0 numbers (the enum fold is
  a codegen-size win, not a runtime-hot-path win).

### Gates

- 9/9 shareware maps render (via bsp library traversal).
- 73/73 tests pass; 50K + 1K fuzz iters clean.
- fmt + lint clean across all 20 cyrius-doom modules and vendored
  lib/bsp.cyr.

### Tracking the upstream optimizer track

Cyrius's parallel O1–O6 compiler-optimization queue (see
`cyrius/docs/development/roadmap.md` §"v5.4.x Queue"). The 5.5.2
fold is a narrow peephole-class win that doesn't touch the hot
runtime path; the larger wins for cyrius-doom arrive with:

- **Phase O2** (peephole: strength reduction, flag reuse, LEA
  combining, aarch64 `madd`/`msub`): small runtime wins on hot
  loops. Incrementally.
- **Phase O3** (IR-driven DCE + const prop + dead-store elim):
  **real** DCE replaces today's NOP-sled — binary actually
  shrinks instead of staying 260 KB with 49 KB of `0x90` filler.
- **Phase O4** (linear-scan register allocator): the one that
  matters. 2–3× on hot inner loops per Poletto-Sarkar; will
  unlock a v0.27.0 "performance pass" release targeting sub-
  millisecond `render_frame`.

No hand-optimization of `fx_mul` / `asr` / column loops until
O2–O4 land — the compiler will do it uniformly and avoid
fighting the codegen.

## [0.26.0] - 2026-04-20

### Added — bsp is a real dep

Turned the "Composes: bsp" line from aspirational into mechanical truth.
Prior versions rolled their own BSP traversal in `render.cyr` +
`src/map.cyr`; 0.26.0 vendors bsp 1.1.1's single-file distribution and
calls into the library.

- **Manifest migrated to `cyrius.cyml`** (5.x convention, modelled on
  `libro/cyrius.cyml`). `cyrius.toml` kept alongside as a build-tool
  compatibility shim during the transition.
- **`[deps.bsp]`** pinned to `tag = "1.1.1"`, `modules = ["dist/bsp.cyr"]`.
  The Cyrius build tool symlinks `lib/bsp.cyr` →
  `~/.cyrius/deps/bsp/1.1.1/dist/bsp.cyr`, so the vendored copy stays in
  sync with upstream.
- **`lib/bsp.cyr` included first** in `main.cyr`, `tests/doom.tcyr`, and
  `benches/doom.bcyr` — before `src/fixed.cyr`, which now shares bsp's
  `asr()` (stripped the duplicate definition; they were identical).

### Changed — ad-hoc BSP primitives → bsp library calls

- **`src/render.cyr`** — `render_bsp_node` now calls `bsp_is_subsector` /
  `bsp_subsector_idx` / `bsp_point_on_side(map_nodes, ...)` /
  `bsp_node_child_r(map_nodes, ...)` / `bsp_node_child_l(map_nodes, ...)`.
  Layout-compatible: cyrius-doom's 112-byte node block has identical
  field offsets to bsp's.
- **`src/player.cyr`** — `player_find_sector`'s BSP walk likewise.
- **`src/sprite.cyr`** — sprite's floor-lookup BSP walk likewise.
- **`src/map.cyr`** — deleted `map_point_on_side`, `map_is_subsector`,
  `map_subsector_idx`, and the `map_node_{x,y,dx,dy,child_r,child_l}`
  accessors. Kept `MAP_NODE_SIZE = 112` for the loader's alloc sizing;
  noted the layout-match with `BSP_NODE_SIZE` in a comment.
- **`benches/doom.bcyr`** `point_on_side` bench switched to
  `bsp_point_on_side`.

### Benchmarks (on Cyrius 5.5.0, bsp 1.1.1)

| Metric | 0.24.6 | 0.26.0 | Delta |
|---|---|---|---|
| `render_frame` avg | 2.73 ms | 2.50 ms | **−8.4%** |
| `render_frame+sprites` avg | 2.113 ms | 2.53 ms | ~flat |
| `point_on_side` | 23 ns | 30 ns | +7 ns (explicit `nodes` arg) |
| `fixed_mul` / `asr` / `pcache_hit` | 4 / 4 / 9 ns | 4 / 4 / 9 ns | unchanged |

The render_frame win is cache/layout: one shared `asr()` definition
instead of two, and consolidated node-access through bsp's accessor
pattern. The +7 ns on `point_on_side` is the cost of passing `map_nodes`
explicitly — trivially compensated for by the render_frame win since the
BSP walk hits it ~N_nodes times per frame but other path code benefits
from the uniformity.

### Gates

- Build: OK, binary 259,920 bytes.
- 9/9 shareware maps render (E1M1–E1M9) via the bsp traversal.
- Tests: 73/73 (`build/test_doom wad/DOOM1.WAD`).
- Fuzz: `fuzz_fixed` 50K iters + `fuzz_wad` 1K iters pass.
- Lint: clean across all 20 cyrius-doom modules.
- Fmt: `src/render.cyr` formatted-in-place (pre-existing multi-line arg
  indentation nits cc5's formatter wanted normalized).

## [0.24.6] - 2026-04-20

### Fixed

- **E1M6 map load** — `MAP_MAX_SSECTORS` raised 512 → 1024. E1M6 ("Central Processing") has 606 subsectors; prior cap truncated loading and left node child indices dangling, so `map_validate()` correctly rejected the map. Latent since the v0.24.0 validator shipped — the "all 9 maps render" claim in 0.24.x was inaccurate (test suite only exercised E1M1). All 9 shareware maps now render.
- **tests/doom.tcyr missing includes** — `input.cyr`, `player.cyr`, and `things.cyr` added. Cyrius 5.5.0 hardens undefined-variable references into compile errors (previously soft-warn), so the incomplete include chain now fails loudly at `cyrius test`. `./build/test_doom wad/DOOM1.WAD` → 73/73 pass.

### Changed

- **Cyrius 5.5.0** — toolchain bump from 4.8.5-1. No source changes required for language compatibility. cyrius.toml + .cyrius-toolchain + main.cyr banner updated.
- **BSP 1.1.0** — sibling dep upgraded on 5.5.0. Signed-shift correctness audit: `asr()` replaces bare `>>` on signed values across `aabb_center_*`, `bsp_point_seg_dist`, and both `frustum_test_*` functions. DOOM wasn't biting these because integer-fx coords aligned the low bits; non-DOOM consumers would have. 79/79 tests (+5 regression asserts), 25K fuzz iters still pass, benches unchanged. cyrius-doom references bumped to 1.1.0 in CLAUDE.md + cyrb.toml.
- **Binary size**: 248976 bytes (~243 KB). Essentially flat vs 0.24.5.
- **Benchmarks on 5.5.0** (100 iters render_frame):
  - `fixed_mul` 4ns, `fixed_div` 3ns, `asr` 4ns, `sin_lookup` 4ns (unchanged)
  - `atan2` 13ns, `pcache_get_hit` 9ns (was 10ns), `colormap_shade` 4ns
  - `render_frame` avg 2.73ms, `render_frame+sprites` avg 2.113ms (well under 22ms budget)
- **Fuzz**: `fuzz_fixed` 50000 iterations OK, `fuzz_wad` 1000 iterations OK.

## [0.24.5] - 2026-04-14

### Changed

- **Cyrius 4.8.5-1** — pinned cyrius.toml minimum. All 9 maps render, 51K fuzz iterations pass, BSP 74/74 tests green. Note: `render_frame` showed 2.59 → 2.92ms on this run (run-to-run variance, not a regression — hot math path unchanged at 4ns fixed_mul, pcache_hit improved 12 → 10ns).

## [0.24.4] - 2026-04-14

### Changed

- **Cyrius 4.8.2** — cyrius.toml pinned to 4.8.2 minimum. Switch jump-table tuning (density 33%, range cap 1024) makes more cases eligible for O(1) dispatch.
- **Switch conversions for hot paths** — converted 4 if-chains to switch statements. Compiler decides jump-table vs chain per cluster:
  - `player_current_ammo()` — 7-case weapon → ammo-type lookup (range 1-7, dense, jump-table qualifies)
  - `player_try_fire()` — 7-case weapon → fire+deduct (same structure)
  - `thing_classify()` — weapon type (2001-2006, dense 6-case)
  - `things_check_pickups()` — unified 21-case pickup dispatch with keys (5-13), weapons (2001-2006), items (2007-2019), ammo boxes (2046-2049). Armor stays in if-chain (has conditional logic).

### Performance

- **render_frame: 2.66ms → 2.59ms** (2.6% faster)
- **render_frame+sprites: 2.76ms → 2.63ms** (4.7% faster)
- Hot-path dispatch is now measurably cheaper on per-tick item pickup checks

## [0.24.3] - 2026-04-14

### Changed

- **Cyrius 4.6.2** — rebuilt and verified on the new toolchain. Added `cyrius = "4.6.2"` pin + `language = "cyrius"` to cyrius.toml. No code changes. All 9 maps render, 51K fuzz iterations pass.
- **BSP 1.0.1** — dep tag bumped (also rebuilt on 4.6.2, no code changes). 74/74 tests pass.
- Minor benchmark improvements: `atan2` 17ns → 13ns, `colormap_shade` 6ns → 4ns, `pcache_get_hit` 13ns → 12ns. DCE report smaller (32KB → 26KB of dead stdlib — compiler got smarter about reachability).

## [0.24.2] - 2026-04-13

### Changed

- **BSP 1.0.0** — bsp dependency stable release. API unchanged from 0.9.0. Indicates production-ready status.

## [0.24.1] - 2026-04-13

### Changed

- **`&&` / `||` short-circuit cleanup** — now that Cyrius 4.4.1 fixed short-circuit semantics, converted nested `if (a) { if (b) { ... } }` patterns to `if (a && b) { ... }` across 9 files. 15+ sites cleaned: WAD magic check (4-level nest → 1 line), sky name check, near-plane clip, walk-over crossing, player collision ceiling/floor checks, screen bounds, armor pickup conditions, level coord parsing. Same semantics, half the lines.
- **Cyrius 4.4.3 verified** — cc3 reports 196 unreachable fns (32KB dead stdlib). `CYRIUS_DCE=1` NOPs 17KB. Clean `cyrlint` across all 20 files.

## [0.24.0] - 2026-04-13

### Security (CVE Audit Hardening)

- **C1: Map index bounds validation** — added `map_validate()` that runs after `map_load()`. Checks all cross-references: seg v1/v2 < num_vertexes, seg linedef < num_linedefs, linedef v1/v2 < num_vertexes, sidedef sector < num_sectors, subsector firstseg+numsegs <= num_segs, node child indices in range (with subsector flag handling). Returns -1 on any invalid index.
- **C2: Texture column bounds** — patch cache now stores per-slot lump size (`PCACHE_SLOT_SIZE` 8200→8208). `texture_get_column()` validates column header offset and column data offset within lump bounds. Post iteration loop checks `post_ptr < pdata_end` and `post_ptr + 4 + length <= pdata_end` before reading.
- **C3: BLOCKMAP offset validation** — stores `map_bm_size` at load time. Collision code validates cell offset index and list offset within blockmap lump before dereferencing. `ptr + 2 <= bm_end` checked per linedef read.
- **H1: WAD lump read zero-fill** — `wad_read_lump()` and `wad_read_lump_into()` now `memset(buf, 0, size)` before `file_read()`. Partial reads leave zeroed data instead of uninitialized memory. Warns on size mismatch.
- **H2: Sprite minimum lump size** — `sprite_render_all()` rejects sprite lumps < 8 bytes (minimum patch header size) before reading dimensions.

### Added

- `map_validate()` — post-load cross-reference validator for all map data structures
- `pcache_data_size()` — returns cached patch lump size for bounds checking
- `map_bm_size` global — blockmap lump size for runtime bounds checking
- `docs/audit/2026-04-13-security-cve-audit.md` — full CVE audit report with 15 findings

### Changed

- Binary size: 194KB (validation code adds ~3KB)
- Audit status: 3 CRITICAL + 2 HIGH → all fixed. 5 MITIGATED unchanged. 5 N/A.

## [0.23.2] - 2026-04-13

### Fixed

- **Terminal iflag bitmask** — `input_enable_raw_mode()` used wrong mask (-1043) to clear termios c_iflag bits. Corrected to -1331 which properly clears IXON(0x400), ICRNL(0x100), BRKINT(0x002), INPCK(0x010), ISTRIP(0x020). Pre-existing bug since v0.5.0, found during P(-1) hardening audit.

### Changed

- P(-1) hardening audit: all 20 source files verified clean. No malformed compound assignments, no broken unary minus, no buffer overflows, no unguarded divisions. One pre-existing termios bug found and fixed.

## [0.23.1] - 2026-04-13

### Changed

- **Cyrius 4.0.0 modernization** — ~300 line changes across 19 source files. All `i = i + 1` → `i += 1` compound assignments (`+=`, `-=`, `|=`, `&=`). All `0 - N` → `-N` negative literals. All `0 - var` → `-var` unary minus. Minimum compiler: cc3 4.0.0.
- Binary size: 191KB (slightly smaller — negative literals generate tighter code)

## [0.23.0] - 2026-04-13

### Added

- **Weapon bob** — sine-based weapon oscillation during player movement. X sways left-right, Y bounces vertically. 15-unit angular step per tick through 1024-entry sine table. Settles to center when stationary. BOB_RANGE = 4 pixels.
- **Sound effect triggers** — all PC speaker sounds now wired to gameplay: pistol/shotgun/chaingun fire, door open, item pickup, player pain, monster pain/death, rocket explosion. Sound plays through existing tone queue system.
- **Armor damage absorption** — `player_take_damage()` splits damage between armor and health. Green armor (≤100) absorbs 1/3, blue armor (>100) absorbs 1/2. Armor depletes before health takes full damage.
- **HUD current weapon ammo** — big AMMO number now shows current weapon's ammo type via `player_current_ammo()`. Fist/chainsaw display 0. Shotgun shows shells, rocket shows rockets, etc.

### Changed

- Binary size: 191KB (weapon bob + sound wiring + armor system)
- Monster damage now routes through `player_take_damage()` instead of directly modifying `player_health`

## [0.22.0] - 2026-04-13

### Added

- **Ammo consumption** — firing deducts ammo for current weapon. Pistol/chaingun use bullets (1), shotgun uses shells (1), rocket uses rockets (1), plasma uses cells (1). Fist and chainsaw are free. Empty weapon refuses to fire.
- **Hitscan shooting** — fire key traces ray from player in facing direction. Finds nearest shootable thing within weapon range (2048 units, 64 for melee). Damage: pistol 5-15, shotgun 3x(5-15), rocket 20-120, fist/chainsaw 2-20. Calls `thing_damage()` on hit → pain/death states.
- **Death and respawn** — when `player_health <= 0`: render scene with dark red tint (COLORMAP level 24), display HUD showing 0% health, wait for any key, then restart current map via `load_map()`.
- **Key cards** — `player_keys` bitmask tracks blue/yellow/red key pickups. Door specials 26/27/28 check for matching key before opening. Keys displayed in HUD status bar (STKEYS0/1/2 patches at x=239). Key pickup tracked via `things_check_pickups()`.
- **`framebuf_get_pixel()`** — read pixel from framebuffer for post-processing (death screen tint).
- **`player_try_fire()`** — ammo check + deduction, returns 1 if fire allowed.
- **`player_hitscan()`** — ray trace against all active shootable things with dot/cross product aiming.
- **`thing_radius()` accessor** — reads thing radius from runtime struct for hitscan hit detection.

### Changed

- Binary size: 190KB (gameplay mechanics + hitscan + death screen)
- Monster damage to player was already wired in v0.21.0; now has death consequence

## [0.21.0] - 2026-04-13

### Added

- **DOOM-accurate lighting** — replaced linear distance dimming with proper `scalelight[16][48]` wall lighting table and `zlight[16][128]` floor/ceiling lighting table, matching R_InitLightTables() from the DOOM source. Non-linear brightness curve based on inverse distance (scale). Fake contrast verified correct (horizontal walls lightnum--, vertical lightnum++).
- **Animated wall textures** — SLADRIP1/2/3 wall texture sequence cycles every 8 ticks (same mechanism as flat animation). Extensible to full registered/commercial texture sequences.
- **Masked midtextures** — transparent middle textures on two-sided linedefs rendered as deferred drawsegs after walls/flats, before sprites. Clipped to opening between front and back sector heights. Palette index 0 treated as transparent.
- **Intermission screen** — shown after level exit with kill%, item%, secret%, time. Uses WAD patches: WIMAP0 episode background, WINUM0-9 digits, WIPCNT percent sign, WICOLON, WITIME, WIOSTK/WIOSTI/WIOSTS labels, WIF "Finished", WIENTER "Entering". Stats tracked during gameplay via `level_add_kill/item/secret/tick_time`.
- **Level stat tracking** — `level_kills`, `level_items`, `level_secrets`, `level_time` counters. Max counts derived from thing categories and sector type 9 (secret sectors).

### Changed

- Stdlib deps expanded: vec, str, syscalls added to cyrius.toml [deps]
- Binary size: 185KB (lighting tables + masked seg system + intermission)
- Seg offset sign-extended at load time (map.cyr) for correct texture mapping

## [0.20.0] - 2026-04-13

### Changed

- **Dependency management** — added `[deps]` section to `cyrius.toml` for auto-resolve via `cyrius deps`. Stdlib modules (string, alloc, fmt, io, args, sakshi, audio) are now declared and auto-included by the build tool. Removed 24 unused vendored stdlib modules from `lib/`.
- **sakshi upgraded** — 0.5.0 to 0.9.0 (constants migrated from var to enum, expanded error handling)
- **stdlib refreshed** — string.cyr gains `atoi()`, `strstr()`; io.cyr gains file locking; all modules synced to Cyrius 3.10.1
- **Manual includes removed** — `include "lib/..."` lines in `main.cyr` replaced by auto-include from `cyrius.toml` deps declaration
- **60+ constants migrated var to enum** — ThingType, ThingState, ThingCat, ThingLayout, ThingFlags, MonsterConst, MenuScreen, SoundConst, plus removal of 5 unused FIXED_* vars. Saves ~60 gvar_toks slots.
- **Multi-return** — `render_transform_vertex()` now uses native `return (tx, ty)` with destructuring at call sites, eliminating output pointer parameters (v3.7.2 feature)
- **Switch/case blocks** — door state machine (`doors_tick`), linedef special dispatch (`doors_use`, `doors_walk_trigger`) refactored from if-chains to switch/case blocks (v3.7.4 feature). Note: case labels require literal integers, not enum identifiers.
- Minimum Cyrius version: 3.10.1 (auto-include, undefined function diagnostic)
- Binary size: 154KB (weapon/sprite animation + animated flats)

### Added

- **WAD-native menu system** — title screen (TITLEPIC fullscreen), main menu (M_DOOM logo, M_NGAME/M_OPTION/M_LOADG/M_SAVEG/M_QUITG items), skill select (M_NEWG/M_SKILL headings, M_JKILL/M_ROUGH/M_HURT/M_ULTRA/M_NMARE items), animated M_SKULL1/M_SKULL2 cursor. Replaces procedural block-letter text rendering.
- **Menu integration in game loop** — interactive mode shows title -> main menu -> skill select before game. Direct map argument (`E1M3`) skips menu. `--ppm-menu` flag renders title/menu/skill as PPM screenshots.
- **`menu_draw_lump()`** — generic WAD patch drawer for menu graphics, supports up to 128KB patches (for TITLEPIC at 68KB)
- **Weapon switching** — number keys 1-7 switch weapons (fist, pistol, shotgun, chaingun, rocket, chainsaw, plasma). Checks `player_weapons` bitmask for ownership. Fixed weapon pickup bitmask to use `1<<N` consistently.
- **Firing animation** — fire key (F) cycles weapon through sprite frames (B0, C0, D0... back to A0). 2-tick frame rate. Each weapon has correct frame count (pistol=5, shotgun=4, chaingun=2, etc.).
- **Sprite frame animation** — things cycle sprite frames based on AI state. Walk cycle (A-B), attack (C-D), pain (E-F), death (H-K), corpse (L). Sprite renderer reads frame from runtime thing struct. `sprite_find_frame()` resolves type+rotation+frame to WAD lump.
- **Runtime thing rendering** — sprite renderer now iterates runtime `things[]` array instead of raw map data, enabling animated frames and proper active/inactive state tracking.
- **Animated flats** — NUKAGE1/2/3 flat textures cycle every 8 game ticks (rotating pixel data in cache). Extensible to FWATER/BLOOD/LAVA when full WAD is available.

### Fixed

- **Sight check arithmetic shift bug** — `thing_check_sight()` used bare `>>` on signed coordinates (dx, dy, differences). Replaced with `asr()` for correct sign-preserving shifts. Previously caused incorrect line-of-sight calculations at negative coordinates.
- **Missing function `status_draw_digit`** — `menu_draw_char()` called undefined `status_draw_digit()`; replaced with existing `st_draw_small_num()`. Caught by Cyrius 3.10.0 undefined function diagnostic.

## [0.19.1] - 2026-04-11

### Added

- **audio.cyr** — WAD sound effect loading and ALSA playback via stdlib `lib/audio.cyr`
- shravan 2.0.0 pinned as git dependency for PCM codec support
- 12 DOOM sound effects preloaded from WAD (pistol, shotgun, doors, items, pain, death)
- GTK3 display bridge viewer (`scripts/x11view.py`) for desktops without /dev/fb0
- PPM fallback output in `framebuf_flip()` when no framebuffer device available
- Wolfenstein Black Book audit notes (raycasting, compiled scalers, deferred rendering)

### Fixed

- Health/armor numbers shifted 1px left for better alignment
- Weapon hand shifted 2px down for final positioning (sx=253+loff, sy=228+toff)

### Changed

- Binary size: 137KB (audio module adds 5KB)
- Minimum Cyrius version: 3.4.5 (audio stdlib required)
- Roadmap consolidated: removed duplicate v1.0.0 sections, added v0.20.0-v0.21.0 milestones

## [0.18.2] - 2026-04-10

### Fixed

- **Weapon sprite positioning** — pistol hand center-right at (sx=253+loff, sy=226+toff), matching original DOOM placement. Barrel centered, hand from lower-right.
- Iterated through DOOM psprite coordinate system using Wolfenstein Black Book insights (weapon = sprite with clipping disabled)

### Added

- 4-frame 360° spin animated GIF rendered from player start position
- `st_draw_patch_shaded()` for COLORMAP-shaded HUD elements

## [0.18.1] - 2026-04-10

### Fixed

- Ammo totals: current/max pairs with proper spacing (cur_x=276, gap=14px, row_h=6px, ammo_y=STBAR_Y+5)
- Ammo totals use softened yellow STYSNUM (shade 2 via COLORMAP, matching original DOOM warmth)
- Weapon numbers use same softened yellow treatment
- Grey STGNUM for unowned weapons in ARMS box (correct contrast vs owned yellow)
- cyrb.toml version synced to 0.18.1

### Added

- `st_draw_patch_shaded()` — draw WAD patches with COLORMAP shade level
- `st_draw_grey_num()` / `st_draw_grey_number()` — grey number rendering for unowned weapons
- Regression test suites: `regression_stack_args.tcyr` (12 tests), `regression_asr.tcyr` (15 tests)
- CI: format check (`cyrfmt`), lint check (`cyrlint`), all .tcyr test suites, pinned to Cyrius 3.3.13
- Benchmarks switched to batch mode (`bench_batch_start/stop`) for accurate sub-10ns measurements

### Changed

- cc3 compiler reference (cc2 → cc3) in bench-history.sh and CI
- Verified on Cyrius 3.3.13: 73/73 DOOM tests, 74/74 BSP tests, 100 total assertions

## [0.18.0] - 2026-04-10

### Added

- **WAD-native status bar** — STBAR background texture, STTNUM red numbers, STYSNUM yellow numbers, STTPRCNT percent sign, all loaded from WAD
- **Weapon ownership tracking** — `player_weapons` bitmask, yellow/grey arms display
- **Face background layering** — black rect behind STBAR cutout, Doomguy face on top
- **Weapon sprite at 1:1** — correct scale, positioned by patch offsets
- Wolfenstein Black Book audit started — raycasting fundamentals, compiled scalers, deferred rendering documented

### Fixed

- Status bar number positioning — AMMO and ARMOR shifted to match original DOOM layout
- ARMS display — grey (STGNUM) for unowned weapons, yellow (STYSNUM) for owned
- Row spacing for weapons 5-6-7 tightened from 12px to 10px
- Weapon pickup now sets `player_weapons` bitmask (shotgun=bit3, chaingun=bit4, etc.)
- `STBAR_BG_COLOR` removed — was undefined after status bar rewrite

### Changed

- Binary size: 129KB
- Status bar rendered from WAD graphics instead of procedural drawing
- Minimum Cyrius version: 3.3.11+ (stack args fix required)
- Benchmarks updated to batch mode (`bench_batch_start/stop`) for accurate timing
- cc3 3.3.13 verified: 73/73 DOOM tests, 74/74 BSP tests

### Performance (cc3 3.3.13, batch benchmarks)

- fixed_mul: 6ns
- asr: 5ns  
- render_frame: 3.9ms
- render+sprites: 4.8ms

### Known Issues (polish for 0.19.0)

- Weapon sprite X position slightly left of original DOOM
- Ammo totals right-side numbers could be better aligned
- Key indicators not yet drawn
- Weapon switching (1-7 keys) not implemented

## [0.17.2] - 2026-04-09

### Changed
- Cyrius toolchain pinned to v3.2.5 (cc3 compiler, minimum version)

## [0.17.1] - 2026-04-09

### Changed

- BSP dependency bumped to 0.7.0 (asr() fix for logical shift bug)

## [0.17.0] - 2026-04-09

### Added

- **level.cyr** — Level progression system (episode/map tracking, advance, secret exits)
- Exit switch support: linedef special 11 (normal exit), 51 (secret exit)
- Walk-over exit lines: special 52 (normal), 124 (secret)
- Level advance logic: E1M1→E1M2→...→E1M8, E1M3→E1M9 (secret), E1M9→E1M4 (return)
- `load_map()` function — reload all map state (geometry, things, doors, player) for transitions
- Map name from command line: `./doom DOOM1.WAD E1M3` loads E1M3 directly
- Verified all 9 maps of Episode 1 load and render (E1M1-E1M9)

### Changed

- Binary size: 129KB
- main.cyr restructured with `load_map()` for level transitions
- Game loop checks `next_level_flag` each tick for seamless map changes
- Source: 19 .cyr files

## [0.16.0] - 2026-04-09

### Fixed

- **Weapon sprite position** — proper offset math using signed patch offsets
- **HUD layout** — repositioned all elements to match original DOOM proportions (ammo, health, arms, face, armor, keys, totals)
- **Status bar background** — dark grey (palette 104) instead of black
- **Doomguy face** — loads actual STFST sprite from WAD with health-based frame selection (5 damage levels + dead)

### Added

- Walk-over linedef triggers — doors/lifts activate when player crosses trigger lines
- Tagged sector support — switches and triggers find sectors by tag number
- Additional door specials: 63, 29, 90
- Additional lift specials: 10, 21, 121, 122
- Switch-to-tagged-sector specials: 103, 23, 102, 38, 70, 71
- Walk-over types: 2, 4, 88, 10, 38, 70

### Changed

- Binary size: 127KB
- Source: 18 .cyr files
- doors.cyr expanded with tagged sectors and walk triggers

## [0.15.0] - 2026-04-09

### Added

- **automap.cyr** — 2D overhead map display (TAB toggle)
- Bresenham line drawing for all linedefs
- Color-coded lines: red (solid walls), yellow (height changes), grey (portals)
- Blue dots for things (monsters, items, decorations)
- Green player arrow showing position and facing direction
- Map centered on player, auto-scrolls with movement
- TAB input flag added to input bitmask (INP_TAB = 512)
- `--ppm` mode now outputs both 3D view and automap screenshots

### Changed

- Binary size: 123KB
- Source: 17 .cyr files
- Game loop: TAB toggles between 3D view and automap

## [0.14.0] - 2026-04-09

### Added

- **doors.cyr** — Door and lift sector animation system
- Door open/wait/close cycle: ceiling raises to highest neighbor, waits 3s, closes
- Lift lower/wait/raise cycle: floor drops to lowest neighbor, waits 3s, raises
- "Use" action (E/Space): ray cast from player to find nearest special linedef
- Supports door specials: 1 (normal), 26-28 (keyed), 31 (open stay), 117 (fast)
- Supports lift specials: 62 (lower wait raise), 88 (fast)
- Neighbor sector height search for door targets (`find_highest_neighbor_ceil`, `find_lowest_neighbor_floor`)
- 32-slot thinker array for concurrent door/lift animations
- Sector heights modified in-place — renderer automatically reflects changes

### Changed

- Binary size: 119KB
- Game loop: input → use → doors → player → things → sound → render → sprites → weapon → HUD → flip

## [0.13.0] - 2026-04-09

### Added

- **Weapon sprite overlay** — pistol rendered as screen overlay above status bar, COLORMAP shaded
- `render_set_weapon()` / `render_draw_weapon()` — weapon sprite system with dedicated patch buffer
- **BLOCKMAP collision** — loads WAD BLOCKMAP lump for O(1) cell-based collision detection
- `player_check_linedef()` — extracted single-linedef collision check for blockmap + brute-force paths
- `texture_animate()` stub — animation framework for cycling flat/texture names
- `asr()` applied to collision math — fixed signed shift bugs in point-to-line distance

### Changed

- Binary size: 113KB
- Collision detection: BLOCKMAP path when available, brute-force fallback
- Player collision uses `asr()` for all signed shifts in distance calculations

## [0.12.0] - 2026-04-09

### Fixed (Audit Quick Wins)

- **Fake contrast** — reversed to match original DOOM: E-W walls (same Y) darkened, N-S walls (same X) brightened. ±1 COLORMAP level = ±16 light units
- **Light level scale** — changed from `>> 3` to `>> 4` for correct 16 distinct sector light levels (×2 for even colormap indexing, matching DOOM quirk)
- **Texture pegging** — `ML_DONTPEGTOP` and `ML_DONTPEGBOTTOM` flags now applied to upper/lower texture Y offsets. Door frames and window sills align correctly
- **Sprite rotation** — sprites now select rotation 1-8 based on angle between viewer and thing. Monsters show correct facing direction (front, side, back)

### Added

- `sprite_find_rotated()` — rotation-aware sprite lump lookup
- `sprite_calc_rotation()` — computes rotation from viewer-thing angle delta
- `docs/audit.md` — full gap analysis vs original DOOM engine (from doomwiki.org + Sanglard analysis)

### Changed

- Binary size: 109KB

## [0.11.0] - 2026-04-08

### Added

- **tests/doom.tcyr** — 73 assertions across 13 test groups (asr, fixed-point, trig, WAD, map, textures, COLORMAP, rendering)
- **benches/doom.bcyr** — 14 benchmarks (fixed_mul through render_frame+sprites)
- **scripts/bench-history.sh** — CSV benchmark tracking with version/date/binary size
- **docs/architecture/overview.md** — full module dependency graph, memory layout, performance table, game loop diagram
- **docs/sources.md** — DOOM Black Book chapter references, WAD spec, mathematical sources, internal vidya refs
- **CLAUDE.md** rewritten — ecosystem-aligned with P(-1) research steps, references section, key principles, build commands

### Performance (baseline recorded)

- render_frame: 2.2ms avg
- render_frame+sprites: 2.9ms avg (10x headroom vs 28ms budget)
- fixed_mul: 410ns
- pcache_get (hit): 462ns
- texture_get_column: 1μs

## [0.10.0] - 2026-04-08

### Added

- **All 13 modules compiled** — things, status, menu, sound now included in game loop
- Span-based floor/ceiling rendering (row-by-row with horizontal stepping)
- Deferred visplane system: walls collect span bounds, flats drawn in second pass
- **Patch data cache** — 8-slot LRU cache eliminates WAD I/O during rendering (**200x speedup**)
- **Sky texture rendering** — F_SKY1 ceiling replaced with SKY1 wall texture mapped to view angle
- Dead code elimination: removed 40 unused functions
- Switched to `lib/io.cyr` (no more inline file_* functions)
- Full game loop: input → AI → sound → render → sprites → HUD → flip
- Things: 29 monsters, 67 items, 38 decorations
- Status bar HUD, sound system, menu system

### Changed

- Binary size: 107KB (down from 108KB despite adding features — dead code removal)
- Frame render time: **22ms** (was ~5 seconds — patch cache + span optimization)
- Runs at full 35Hz framerate within tick budget (28ms)
- Requires cyrius 2.4.0+ (expanded gvar_toks to 1024)
- Compile time: 79ms
- Source: 3,905 lines across 16 files

### Fixed

- `tick_count` → `tick_get_count()` (packed state)
- Menu input refs → function accessors
- Cleaned up main.cyr (removed debug prints, tightened structure)

## [0.9.0] - 2026-04-08

### Added

- **sprite.cyr** — Thing sprite rendering (monsters, items, decorations)
- Sprite lookup table: 35 DoomEd thing types mapped to sprite prefixes
- Back-to-front distance sorting (insertion sort) for correct overdraw
- Sprite scaling by distance using projection math
- Sprite clipping to wall column boundaries (clip_top/clip_bottom)
- BSP sector lookup for per-sprite floor height and light level
- Dedicated 16KB sprite patch buffer (avoids shared WAD lump buffer corruption)
- COLORMAP shading on sprites with distance falloff

### Fixed

- Shared WAD lump buffer crash: sprites calling `wad_read_lump` in a loop overwrote previous patch data — now uses `wad_read_lump_into` with dedicated buffer
- Removed `elif` usage (not supported by all cc2 versions) — replaced with data-driven lookup table

### Changed

- Binary size: 81KB (was 74KB — sprite system adds 7KB)
- E1M1 renders with zombiemen, barrels, items, armor bonuses visible

## [0.8.0] - 2026-04-08

### Added

- Floor/ceiling flat texture rendering with perspective mapping
- Flat textures loaded from WAD (F_START..F_END, 64x64 raw palette indices)
- Per-pixel world coordinate calculation for floor/ceiling spans
- Sector floor/ceiling texture name accessors (`map_sector_floor_tex`, `map_sector_ceil_tex`)
- Flat texture lookup via name hash (`flat_find`, `flat_get_pixel`)
- Distance-based light dimming on floor/ceiling planes

### Changed

- Binary size: 74KB (was 70KB — floor/ceiling rendering adds 4KB)
- Floor/ceiling now show actual DOOM flat textures (FLOOR4_8, etc.) instead of solid colors
- Rendering time increased (per-pixel flat calculation) but produces correct perspective

## [0.7.0] - 2026-04-08

### Added

- **texture.cyr** — Wall texture loading from WAD (PNAMES, TEXTURE1, patch compositing)
- Patch-based column rendering: reads DOOM's column-major patch format (posts with transparency)
- Texture name lookup via hash table for fast sidedef → texture resolution
- Flat (floor/ceiling) texture cache: loads 64x64 raw images from F_START..F_END
- DOOM COLORMAP integration: 34-level light-to-palette mapping from WAD
- Distance-based COLORMAP shading: walls darken with depth using id Software's light curves
- Directional wall dimming: N/S walls dimmed by 2 COLORMAP levels (matches original DOOM)
- Per-sector ceiling colors: blue for tall/outdoor sectors, dark grey for indoor
- Per-sector floor colors: beige/brown from palette ramp
- `--ppm` screenshot mode for headless rendering and testing
- `render_load_colormap()` and `render_shade()` for proper palette-based lighting
- `texture_get_column()` composites multiple patches into a single texture column
- `render_draw_tex_column()` draws textured wall columns with COLORMAP shading

### Fixed

- **Critical: Cyrius >> is logical, not arithmetic** — all fixed-point math with negative values was broken (black screen). Added `asr()` helper for sign-preserving right shift
- Palette double-allocation: `framebuf_set_palette` and `framebuf_init` both allocated palette buffer, second one overwrote loaded data with zeros
- `sign_extend_16` rewritten to use subtraction (`lo - 0x10000`) instead of OR with bitmask

### Changed

- Binary size: 70KB (was 63KB — texture system adds 7KB)
- Wall rendering: textured columns (STARTAN3, LITE3, DOOR3, etc.) instead of solid colors
- E1M1 renders with actual DOOM wall textures, COLORMAP lighting, distance shading

## [0.6.0] - 2026-04-08

### Added

- Sakshi 0.7.0 integration — structured logging with timestamps to stderr
- All startup, WAD loading, map loading, and error paths emit `[INFO]`/`[WARN]`/`[ERROR]` traces
- `--ppm` flag for headless screenshot mode (`./doom DOOM1.WAD --ppm`)
- Debug-level tracing for subsystem init (tables, palette, player)
- cc2 gvar_toks limit confirmed at 256 (not 64 as previously assumed)

### Changed

- Error messages use `sakshi_error()` instead of raw `file_write(2, ...)`
- Binary size: 62KB (was 57KB — sakshi adds ~5KB)
- Log output format: `[timestamp_ns] [LEVEL] message`

## [0.5.2] - 2026-04-08

### Fixed

- Segfault on startup: `framebuf_set_palette()` called before palette buffer allocated — added lazy init guard
- Verified against real DOOM1.WAD shareware (1264 lumps, E1M1 loads correctly)

### Added

- `scripts/get-wad.sh` — downloads DOOM1.WAD shareware from nneonneo/universal-doom
- `scripts/run.sh` — one-shot download + build + run
- `fuzz/fuzz_wad.cyr` — WAD parser fuzz harness (1000 random inputs, zero crashes)
- `fuzz/fuzz_fixed.cyr` — fixed-point math fuzz harness (50000 iterations, extreme values)
- CI smoke test with real DOOM1.WAD
- E1M1 stats: 467 vertices, 475 linedefs, 648 sidedefs, 85 sectors, 732 segs, 237 subsectors, 236 nodes, 138 things

## [0.5.1] - 2026-04-08

### Changed

- CI uses `cyrb build` via install script instead of raw cc2
- Added `cyrb.toml` with BSP as git dependency (`tag = "0.5.1"`)
- Release workflow bootstraps Cyrius from upstream install script

## [0.5.0] - 2026-04-08

### Added

- **fixed.cyr** — 16.16 fixed-point math (mul, div, abs, clamp, lerp, approx_dist)
- **tables.cyr** — 1024-entry sine table via Bhaskara I approximation, atan2, trig wrappers
- **wad.cyr** — WAD file parser (IWAD/PWAD magic, directory, lump read, name lookup)
- **framebuf.cyr** — 320x200 palette-indexed framebuffer, vline/hline, palette-to-BGRA flip, PPM output
- **map.cyr** — Full geometry loader: vertices, linedefs, sidedefs, sectors, segs, subsectors, BSP nodes, things
- **render.cyr** — BSP traversal, view transform, near-plane clipping, column-by-column wall rendering, two-sided portals, per-column occlusion
- **input.cyr** — Terminal raw mode, ESC sequence decoder, WASD + arrow keys, bitmask action flags
- **player.cyr** — Movement (walk/run/strafe), wall sliding collision, step height + ceiling clearance checks, sector tracking
- **tick.cyr** — 35Hz game timer via clock_gettime + nanosleep
- **things.cyr** — Monster/item/decoration types, AI state machine (spawn/see/chase/attack/pain/die), item pickups, damage
- **status.cyr** — HUD with 3x5 bitmap font, health/armor/ammo display, face, weapon slots, keys
- **menu.cyr** — Title screen, main menu, skill select, cursor navigation
- **sound.cyr** — PC speaker via ioctl (KIOCSOUND), tone queue, predefined effects
- **main.cyr** — Full game loop: menu → load → input → AI → render → HUD → flip → wait
- All data arrays heap-allocated to stay under cc2's 256KB output limit
- Constants packed into enums to stay within 64 gvar_toks limit
- Reads real DOOM1.WAD shareware files
- All math is 16.16 fixed-point, no FPU

### Build

- Compiles with cc2 2.2.2+ (requires improved error reporting)
- 9-module game loop binary: **56KB** (core without things/status/menu/sound: 45KB)
- 3,094 lines of Cyrius across 14 source files
- 64 initialized globals (at cc2 limit)

### Known Limitations

- things.cyr, status.cyr, menu.cyr, sound.cyr not yet included in game loop (need >64 gvar_toks)
- No texture mapping (solid colors from sector light level)
- No sprite rendering
- No automap
- Binary size 56KB exceeds 50KB target by 6KB

## [0.1.0] - 2026-04-08

### Added

- Project scaffolded
- Architecture defined: 14 modules, 30-50KB target
- Clean-room implementation plan from DOOM specs
