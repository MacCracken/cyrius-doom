# Cyrius DOOM

> Clean-room DOOM engine in Cyrius. A ~300 KB static binary. Direct framebuffer. No libc. No SDL. Just kernel syscalls.

## What This Is

A playable DOOM engine implemented from documented specs in Cyrius — the sovereign systems language bootstrapped from a 29KB seed. Reads standard DOOM1.WAD shareware files. Full gameplay loop: shoot monsters, collect keys, open doors, die and respawn, transition between all 9 maps of Episode 1.

## Status — v0.37.5

- **The episode plays start to finish**: a scripted run drives the real game loop through a pty at the default
  skill, from E1M1 to the E1M8 finale, carrying its inventory map to map ([`scripts/playthrough/`](scripts/playthrough/))
- **23 modules**, ~14,100 lines of Cyrius
- **446 KB** static ELF (**313 KB** with dead-code elimination), no external dependencies; also builds for AGNOS
- **All 9 shareware maps** (E1M1–E1M9), in a window on Wayland and on AGNOS's desktop, [aethersafha](https://github.com/MacCracken/aethersafha), or on the whole screen without a desktop
- **Under 0.5 ms per frame** with E1M1's monsters spawned, against a 28.6 ms tick
- **Tested**: 760 assertions without a WAD, 896 in the main suite with one, 8 fuzzers, security audits in [`docs/audit/`](docs/audit/)
- Built on the **Cyrius** toolchain pinned in `cyrius.cyml` (live numbers: [`docs/development/state.md`](docs/development/state.md))

### Features

| Category | What's In |
|----------|-----------|
| **Rendering** | BSP traversal, textured walls, floor/ceiling flats, COLORMAP lighting (DOOM-accurate scalelight/zlight tables), fake contrast, sky texture, masked midtextures, animated walls (SLADRIP) and flats (NUKAGE) |
| **Sprites** | Distance-sorted, rotation-aware (8 angles), frame animation (walk/attack/pain/die/dead), wall clipping, sector lighting |
| **Gameplay** | Weapon switching (1-7), firing with ammo consumption, hitscan damage, monster AI (see/chase/attack/pain/die), death + respawn, armor absorption (green 1/3, blue 1/2) |
| **Items** | Health/armor/ammo pickups, weapon pickups (shotgun through BFG), key cards (blue/yellow/red), radiation suit |
| **Doors & specials** | Open/wait/close, lifts, key-locked doors (specials 26/27/28), walk-over triggers, tagged sector activation, stairs and floor movers, teleporters (player + monster, telefrag), damaging floors, E1M8's boss death |
| **HUD** | WAD-native status bar (STBAR, STTNUM, STYSNUM), Doomguy face (health-based), ARMS display, key indicators, current weapon ammo |
| **Menus** | TITLEPIC title screen, M_DOOM logo, M_SKULL animated cursor, skill select, all from WAD patches |
| **Intermission** | Kill%, item%, secret%, time after level exit (WIMAP0 background, WINUM digits, D_INTER); the episode finale (text over FLOOR4_8 with D_VICTOR, then the end picture) |
| **Audio** | ALSA PCM playback via stdlib, 12 WAD sound effects cached |
| **Other** | Automap (TAB), level transitions (E1M1→E1M8 + the E1M9 secret level, ending in the finale), weapon bob, PC speaker sounds |

## Build & Run

```sh
# Download shareware WAD
sh scripts/get-wad.sh wad

# Build (requires the Cyrius toolchain pinned in cyrius.cyml)
cyrius build src/main.cyr build/doom

# Run: a window where there is a desktop, else /dev/fb0 (or the GTK viewer). --fb0 takes the whole screen.
./build/doom wad/DOOM1.WAD

# Run specific map
./build/doom wad/DOOM1.WAD E1M3

# Screenshot mode (headless)
./build/doom wad/DOOM1.WAD --ppm
./build/doom wad/DOOM1.WAD --ppm-menu

# Scripted playthrough, E1M1 -> E1M8 finale (Python 3, stdlib only; 12 to 25 minutes)
python3 scripts/playthrough/playthrough.py build/doom wad/DOOM1.WAD
```

## Controls

```
W/S           — move forward/back
A/D           — strafe
Left/Right    — turn (camera)
Up/Down       — move forward/back
F             — fire
E / Space     — use (doors, switches; again to turn a moving door round)
1-7           — weapon select: 1 fist or chainsaw, 2 pistol, 3 shotgun,
                4 chaingun, 5 rocket launcher, 6 plasma gun, 7 BFG
R             — run
TAB           — automap
Q / ESC       — quit
```

In a window **Ctrl** fires as well. On AGNOS's desktop use F: while Ctrl is held it hands on no other key.

On **AGNOS without a desktop** (real PS/2 keyboard) the controls follow original DOOM more closely:
arrows **strafe**, **Shift**+arrows / **Shift**+A/D **turn**, and **Ctrl fires**.
A raw Linux tty can't report a bare Ctrl or Shift (they're modifiers — no byte),
so the Linux build uses arrows-to-turn and `F`-to-fire until mouse input lands.

## Architecture

```
src/
  main.cyr        — entry, game loop, menu integration
  fixed.cyr       — 16.16 fixed-point math on the native arithmetic shift
  tables.cyr      — 1024-entry sine table (Bhaskara I), atan2, trig wrappers
  wad.cyr         — WAD parser (IWAD/PWAD, directory, lump read/cache)
  framebuf.cyr    — 320x200 palette-indexed framebuffer, PPM output
  map.cyr         — vertices, linedefs, sidedefs, sectors, segs, subsectors, BSP nodes, things
  texture.cyr     — wall texture compositing, flat cache, patch LRU cache, animation
  render.cyr      — BSP traversal, textured walls, COLORMAP lighting, visplane spans, sky, masked midtextures
  sprite.cyr      — thing sprites: distance sort, scale, clip, frame animation, sector lighting
  input.cyr       — terminal raw mode, WASD + arrows, bitmask action flags
  player.cyr      — movement, collision, ammo, hitscan shooting, armor, death/respawn
  tick.cyr        — 35Hz timer on the stdlib clock and sleep
  things.cyr      — monster AI state machine, item pickups, damage, key cards
  status.cyr      — HUD: WAD-native status bar, health/ammo/armor/face/keys
  sound.cyr       — PC speaker tone queue via ioctl
  audio.cyr       — WAD sound effect loading and ALSA playback
  doors.cyr       — door/lift thinkers, key checks, walk-over triggers
  automap.cyr     — 2D overhead map with Bresenham lines
  level.cyr       — level progression, stats tracking, intermission screen
  menu.cyr        — WAD-native title screen, main menu, skill select, M_SKULL cursor
```

## References

- [Game Engine Black Book: DOOM](https://fabiensanglard.net/gebbdoom/) — Fabien Sanglard's engine analysis
- [Unofficial DOOM Specs](https://doomwiki.org/wiki/WAD) — WAD format, lump types, map data
- [DOOM Source Code](https://github.com/id-Software/DOOM) — GPL-2.0 reference (read for understanding, not copied)

## License

GPL-3.0-only. Clean-room implementation — no id Software code copied. WAD format is documented and public.

## Project

Part of [AGNOS](https://agnosticos.org) — the AI-native operating system.
Built in [Cyrius](https://github.com/MacCracken/cyrius) — the sovereign systems language.
