# cyrius-doom Development Roadmap

> **Live state** (current version, sizes, dep pins, gates) lives in [`state.md`](state.md), refreshed every release.
> **Shipped versions** live in [`completed-phases.md`](completed-phases.md), and their detail in [`CHANGELOG.md`](../../CHANGELOG.md).
>
> This file holds **only what is not done yet**. When something ships, its row leaves this file.

**Reorganized 2026-12-30 at v0.37.4.** That release fixed every open bug this file listed. What is left is new
behaviour, fidelity and checks, and it is planned like this:

- **A minor (0.x.0) adds something**: a feature, or a change in how the game plays or looks.
- **A patch (0.x.y) repairs or checks**: bug fixes, tests, refactors, toolchain and dependency bumps. A patch that comes
  up unplanned takes the next patch number and moves nothing. The feature slots were patch numbers of 0.37 before, and
  each unplanned release pushed all of them up, five times in the last two months.

## At a glance

| Release | Kind | What |
|---|---|---|
| [**v0.37.5**](#v0375--housekeeping) | patch | Housekeeping: typed texture errors, the present path under `--lockstep`, captures that see animations |
| [**v0.38.0**](#v0380--interactables-ii) | minor | Interactables II: the remaining line specials, monsters that use doors, switch textures and sounds |
| [**v0.39.0**](#v0390--items-ii) | minor | Items II: backpack, the last three powerups, monster drops, messages and flashes |
| [**v0.40.0**](#v0400--combat-ii) | minor | Combat II: vertical aim, infighting, weapon change when empty, explosion, gib and flash frames |
| [**v0.41.0**](#v0410--lighting-and-planes) | minor | Lighting and planes: blinking sectors, sprite light, sky floors |
| [**v0.41.1**](#v0411--engine-checks) | patch | Engine checks: BSP, collision, blockmap, visplanes, asserted on the finished engine |
| [**v0.42.0**](#v0420--music-ii) | minor | Music II: percussion, pitch bend, expression and pan |
| [**v0.43.0**](#v0430--the-window) | minor | The window: aspect ratio, fill, HiDPI |
| [**v0.44.0**](#v0440--mouse) | minor | Mouse |
| [**v0.45.0**](#v0450--x11-) ⭐ | minor | X11, the one thing v1.0.0 waits for |
| [**v0.46.0**](#v0460--opl2-music) | minor | OPL2 music from GENMIDI |
| [**v1.0.0**](#v100--ship) | major | Ship |

**The critical path is one release: v0.45.0.** Nothing above it in the table blocks it, and it can be taken earlier. It
is cylander's work first, and doom's part is small. If it moves up, the numbers move with it.

Every release that changes how the game plays re-runs the playthrough (`scripts/playthrough/`). A different trajectory is
expected then. A run that no longer reaches the finale is a regression, of the engine or of the bot, and the run's log says which.

---

## v0.37.5 — Housekeeping

No change that a player sees. Gate: every capture and `--ai-probe` line identical.

- **Typed errors in `texture.cyr`**: `texture_get_column` and `texture_init` return a `Result`, as `wad.cyr` does.
- **`--lockstep` presents its frames** through the backend that is selected. `framebuf_flip` returns early there today.
  v1.0.0 needs it: its playthrough has to run on each backend.
- **A capture that sees an animated wall.** No animated texture or flat is in view from any of the nine start positions,
  so SLADRIP's animation is held by unit tests and by no picture. Stage a view of one and add it to the captured set.

---

## v0.38.0 — Interactables II

From the interactables review ([2026-09-26](../audit/2026-09-26-interactables-review.md)) §3.

- **Line specials**: gun-triggered **46** (E1M2's optional area, 26 sectors), donut **9** (E1M2's chainsaw pillar), doors
  **16 / 76** (close, wait 30 s, open).
- **Monsters use lines**: the walk lines 4 / 10 / 88, and doors in their way. `walk_line_cross_side` is the test to share.
- **Feedback (U-9)**: switch textures SW1 ↔ SW2 and back after 35 tics; the sounds of switches, of doors closing, of lifts
  and floors, and of a locked door.

Exit: each special on its real line, in the WAD-gated groups.

## v0.39.0 — Items II

- **Backpack** (type 8, E1M2 to E1M9): twice the ammo limits.
- **The last three powerups of the shareware game**: invisibility, computer map, light amplification, with timers. They
  join the items % then.
- **Drops**: a zombieman's clip and a sergeant's shotgun. They hold half and never count.
- **Pickups move and glow (P-19)**: animation and full-bright frames.
- **The status of the player on screen**: pickup messages, the bonus flash, the red of damage, the green of the radiation
  suit. Nothing says today that the suit is on.

## v0.40.0 — Combat II

- **Vertical aim.** Rockets and fireballs fly level, at the height they were thrown from, and hit a body at any height.
  Vanilla aims them up or down at the target. Needs a vertical speed for projectiles. With it, bullets and missiles can
  miss what stands far above or below. *(New: found with RK-1 in v0.37.4.)*
- **Monsters fight each other.** One that is hit by another turns on it in vanilla. Here it takes the damage and goes on
  after the player. It matters more since v0.37.4, as bullets hit whoever is in the way. *(New, v0.37.4.)*
- **An empty gun is changed by itself**, in vanilla's order of preference. doom only clicks. *(New, v0.37.4.)*
- **Explosion frames** for the rocket (MISL B to D). The blast is one tic long today.
- **Gibs**: the overkill death has its own frames.
- **Muzzle flash of several frames** for chaingun and rocket launcher. Needs a counter of its own, apart from
  `weapon_fire_max`.
- **Teleport fog in vanilla's order**: A B A B, then C to J. doom runs A to J once.

Exit: staged captures at successive tics for each animation.

## v0.41.0 — Lighting and planes

These move pixels, so each has a capture set of its own.

- **Light specials** 1 / 2 / 3 / 8 / 12 / 13 / 17 (108 sectors of the shareware game) and line **35**. The sector struct is
  full: a parallel array.
- **Sprite light (RC-S8)**: sprites dim by an ad-hoc `/96` ramp, walls by vanilla's tables. Use the tables for both.
- **Brightness against the COLORMAP reference**, level by level, written to `docs/audit/`.
- **Half-pixel offsets** in the plane slope and the column centres.
- **F_SKY1 as a floor** is sky. Legal, rare, and not in the shareware maps.

## v0.41.1 — Engine checks

What it delivers is tests, and it comes after the releases that change how the engine moves and draws, so that it asserts
the finished one.

- **BSP**: front-to-back order, and which side a point on the partition line is on. bsp says front, vanilla says back.
  Measure how often a view or a thing lies on one, then match vanilla or write the difference down. A match moves pixels.
- **Every subsector's middle lies in the subsector's own sector.**
- **Wall sliding** as vanilla's, and **blockmap cells** against the plain list of lines, on E1M6.
- **Visplanes and drawsegs under stress**: E1M9 with all its things, and no plane dropped. Back-facing segs are not culled
  and hidden ones still take a slot. Measure whether that matters.

---

## v0.42.0 — Music II

- **Percussion (MUSIC-2)**: channel 15 is dropped, and E1M1's track is driven by its drums. The one with the most effect.
- **Pitch bend, expression and pan (MUSIC-3).**

Exit: `fuzz_mus` over the new paths, and a deterministic dump of E1M1's track.

## v0.43.0 — The window

What it needs of the window itself is asked for in cylander. What doom draws into it is done here.

- **Aspect ratio (WF-4)**: pixels 1.2 times as high as wide, and a mode that fills the window.
- **HiDPI and fractional scale (WF-3)**: on cylander's roadmap.

## v0.44.0 — Mouse

- **Turn, fire and use (WF-1)** from cylander's motion, button and wheel events, through the existing flags.
- **Mouse-look** needs a pointer that stays in the window. cylander does not have that yet, on Wayland or on setu.
- **A sensitivity slider**, like the sound menu's.

After v0.43.0, which settles how window and picture coordinates map.

## v0.45.0 — X11 ⭐

**The critical path.** An X11 half of cylander beside its Wayland and setu ones (WF-5). doom then opens it with the call it
has. This closes "multiple display backends" for v1.0.0.

## v0.46.0 — OPL2 music

GENMIDI's instruments on an OPL2 emulator in 16.16: operators, envelopes, feedback, and rhythm mode in place of the
percussion of v0.42.0. The largest gain in sound that is left, and a large module.

---

## v1.0.0 — Ship

"Plays E1M1 to E1M9 start to finish, on multiple display backends, on AGNOS."

| | State |
|---|---|
| Plays start to finish | ✅ the scripted playthrough, since v0.37.0 |
| Runs on `/dev/fb0` | ✅ |
| Runs on Wayland | ✅ |
| Runs on AGNOS, on the whole screen and as a window of its desktop | ✅ in QEMU on a plain kernel (v0.37.2). ⛔ Not on iron. |
| In the AGNOS initrd | ✅ |
| Runs on X11 | **v0.45.0** |

To do at the tag: the playthrough at Hurt Me Plenty on **each** backend (needs v0.37.5's present path); the closeout pass of
`CLAUDE.md`; and VERSION, `cyrius.cyml`, CHANGELOG, `state.md`, `completed-phases.md` and the tag in agreement.

---

## Blocked — not scheduled

Each needs something that is not there yet.

### Needs a registered DOOM.WAD

The caps have been large enough since v0.34.9. What is missing is the WAD.

- **Play the BFG.** It can be fired since v0.37.4, tested without its maps and sprites and never seen.
- Fast doors and lifts (117 / 118 / 122) run at the normal speed.
- The baron's fireball (F331-1). Barons only bite.
- Lost souls count as kills here and do not in vanilla.
- Level names past episode 1 (RC-G8 L6b), episodes 2 and 3 themselves, their boss rules (E2M8, E3M8, E4M6, E4M8) and their endings.

### Needs hardware

- **A 24-bit `/dev/fb0`.** Drawn correctly in tests since v0.37.4, never seen on a panel.
- **AGNOS on iron**: whether blit#39 waits for the screen there, which would change the frame budget.
- **MUSIC-5**: the loudness of the music was chosen without hearing it.
- **AUDIO-5**: the analog output is recognised by its capture sibling, which a virtual card can have too. vani has no
  call that names the card.

### Needs work elsewhere first

- **GPU present (WF-2)**: cylander has to hand over frames from the GPU, and doom needs a mabda dependency.
- **`CYRIUS_IR=3` for release builds**: identical output and 4,096 bytes less at v0.37.1, but cyrius lists rare
  miscompiles under it that are fixed only in 6.8.0. Look again when the pin is 6.8.x.

### After v1.0.0

PWADs (with a security pass of their own first) · multiplayer over majra · a Wolfenstein 3D mode · the
[AgentWorld crossover](roadmap-crossover.md).

---

## Dropped — do not add again

| Item | Why |
|---|---|
| AUDIO-7: far channel `254 - sep`, and the step at 160 units | No defects. 256 is the right complement for this pan law, or the centre is not in the middle; the step is one part in 256 of rounding. The other two nits of that row were fixed in v0.37.4. |
| BSP recursion depth on AGNOS | Measured at v0.37.4: about 64 bytes a level, at most 1,024 levels in any map that loads and 20 in the shareware game. The stack there is 2 MB. |
| yukti `sys_stat` duplicate | Refuted: doom has no yukti. |
| mabda 3.0 fold, bayan / ganita carve | Refuted: doom uses no JSON or TOML. |
| F26, automap line pre-clip | Measured: negligible. |
| `lib/random.cyr` | Never wanted: `p_random` is vanilla's by design. |
| 48,000 Hz audio | Shipped long ago, as the preferred rate. |
| Peak normalization per sound | Against the choice to keep each sound as loud as it was made. |

---

## Old release numbers

The CHANGELOG, the audits and older documents keep the numbers they were written with.

| Slot | Numbers it had, oldest first | Now |
|---|---|---|
| Interactables II | 0.35.10 / .11, 0.37.1, .2, .3, .4 | its bugs shipped in **v0.37.4**, the rest is **v0.38.0** |
| Items II | 0.35.12, 0.37.2, .3, .4, .5 | **v0.39.0** |
| Combat cosmetics | 0.35.13, 0.37.3, .4, .5, .6 | RK-1 and G-11 shipped in **v0.37.4**, the rest is **v0.40.0** |
| Audio and music fidelity | 0.35.14, 0.37.4, .5, .6, .7 | AUDIO-6 and -7 shipped in **v0.37.4**, the music is **v0.42.0**, typed texture errors **v0.37.5** |
| Lighting and plane parity | 0.35.15, 0.37.5, .6, .7, .8 | **v0.41.0** |
| Engine-invariant audit | 0.35.16, 0.37.6, .7, .8, .9 | G-13 and most of the audit leftovers shipped in **v0.37.4**, the rest is **v0.41.1** |
| Desktop present polish | 0.35.17, 0.37.7, .8, .9, .10 | WF-7 shipped in **v0.37.4**, the rest is **v0.43.0** |
| Mouse | 0.36.0, 0.38.0 | **v0.44.0** |
| X11 | 0.37.0, 0.39.0 | **v0.45.0** |
| OPL2 | 0.38.0, 0.40.0 | **v0.46.0** |
