# cyrius-doom Development Roadmap

> **Live state** (current version, sizes, dep pins, gates, in-flight slot) lives in [`state.md`](state.md), refreshed every release.
> **Historical record** (per-version shipped milestones) lives in [`completed-phases.md`](completed-phases.md).
> **CHANGELOG** ([`CHANGELOG.md`](../../CHANGELOG.md)) is the per-release detail.
>
> This file is **forward-facing only**. When a slot ships, its row moves to `completed-phases.md` and the
> CHANGELOG carries the detail — nothing struck-through accumulates here.

**Reorganized 2026-07-25 at the v0.34.6 cut.** The file had grown to 340 lines organized *by audit round*
(2026-07-08 bites, the 2026-07-12 band, the 2026-07-17 band, July Fable) with 55 already-shipped entries
still in it and roughly 70 open items scattered across `(unslotted)` / `(follow-ups)` / vague `v0.34.x`
buckets. Every open item is now **pinned to a numbered release**; blocked work sits in explicitly-labelled
holding groups instead of interleaved with actionable cuts; and refuted/superseded items are listed once in
[§ Dropped](#dropped--do-not-re-add) so they stop costing review attention every cut.

Verified against the v0.34.6 source tree, not against the previous doc — nine audit findings that had **no
roadmap row at all** are now placed, and six rows describing work already in the tree were struck.

---

## Critical path to v1.0.0 — one release

v1.0.0 is "plays E1M1–E1M9 start to finish, on multiple display backends, on AGNOS". Four of its six
checklist items ship. **v0.37.0 shipped item 1's evidence**: a scripted E1M1 → E1M8 playthrough reaches the
finale through the real game loop at HMP (`scripts/playthrough/`, `--lockstep`). One thing stands in the way:

| Blocker | Release | Why it is the blocker |
|---|---|---|
| X11 backend | **v0.39.0** | The only unmet "multiple display backends" item; fb0 / Wayland ship. ✅ **The window on AGNOS's desktop has its proof** (2026-12-29): started by aethersafha 0.18.7 on a plain agnos 1.59.0 kernel in QEMU and played there, over the kernel's channel. ⛔ Not on iron, and the older `aethersafha-doom-smoke.sh` greens stay retracted. The window is cylander's, which has no X11: it goes there, not here. |

Everything else below is quality, fidelity, robustness, or performance.

---

## The 0.34.x closeout band — COMPLETE

All four cuts shipped 2026-07-26/27, every one byte-identical: **v0.34.7** perf batch C,
**v0.34.8** decoder robustness, **v0.34.9** full-IWAD capacity, **v0.34.10** the `asr()` → `>>>`
migration. Band totals: `render_frame` **1.032 ms → 369 µs (−64%)**, true spawn frame
**1.22 ms → 542 µs (−56%)**. Detail in [`completed-phases.md`](completed-phases.md).

**Two holds moved as a result:**
- **HOLD-A is unblocked on the engine side.** v0.34.9 was the shared prerequisite behind all five
  registered-WAD items — the caps no longer truncate and `TEXTURE2` is parsed. They now need only a
  registered IWAD on the box.
- **HOLD-C loses one item.** The `asr()`→`>>>` migration was gated on a toolchain capability. The rest of that
  group, the cyrius performance work, was cleared at v0.37.1.

**Next up is the gameplay arc**, and it changes character: everything above was byte-identical and
gated on a PPM A/B. Nothing below is.

---

## v0.37.x — The gameplay arc, continued

v0.35.0–v0.35.9 shipped the first half of this arc (sight and wake, the chase, thing physics, real thing-z,
the interactables review, the sprite anchor, Episode end) and v0.36.0 closed out that minor on cyrius 6.7.9;
v0.37.0 shipped the scripted playthrough that proves the episode can be finished and v0.37.1 the cyrius 6.7.24
performance cut, v0.37.2 the window from cylander and v0.37.3 the program for AGNOS in the release; see [`completed-phases.md`](completed-phases.md). These cuts are *not* byte-identical — they change what
monsters do and how a level plays — so each release below names a gameplay gate instead of a PPM A/B, and
re-runs the playthrough (`scripts/playthrough/`): a change that moves the trajectory is expected, one that
stops it reaching the finale is a regression.

> **Renumbered at v0.36.0, v0.37.1, v0.37.2 and v0.37.3.** Unplanned cuts used up the v0.35.x numbers, v0.36.0 and
> v0.37.1 to v0.37.3, so the plan moved, in the same order. The CHANGELOG, audit reports and older docs keep the numbers they
> were written with; read them through this table.
>
> | Before v0.36.0 | v0.36.0 to v0.37.0 | At v0.37.1 | At v0.37.2 | Now | Slot |
> |---|---|---|---|---|---|
> | v0.35.10 | v0.37.0 | v0.37.0 | v0.37.0 | **v0.37.0** (shipped) | Playable start-to-finish ⭐ |
> | v0.35.11 | v0.37.1 | v0.37.2 | v0.37.3 | **v0.37.4** | Interactables II |
> | v0.35.12 | v0.37.2 | v0.37.3 | v0.37.4 | **v0.37.5** | Items II |
> | v0.35.13 | v0.37.3 | v0.37.4 | v0.37.5 | **v0.37.6** | Combat cosmetics |
> | v0.35.14 | v0.37.4 | v0.37.5 | v0.37.6 | **v0.37.7** | Audio + music fidelity |
> | v0.35.15 | v0.37.5 | v0.37.6 | v0.37.7 | **v0.37.8** | Lighting + plane parity |
> | v0.35.16 | v0.37.6 | v0.37.7 | v0.37.8 | **v0.37.9** | Engine-invariant audit |
> | v0.35.17 | v0.37.7 | v0.37.8 | v0.37.9 | **v0.37.10** | Desktop present polish |
> | v0.36.0 | v0.38.0 | v0.38.0 | v0.38.0 | **v0.38.0** | Mouse / pointer input |
> | v0.37.0 | v0.39.0 | v0.39.0 | v0.39.0 | **v0.39.0** | Native X11 backend ⭐ |
> | v0.38.0 | v0.40.0 | v0.40.0 | v0.40.0 | **v0.40.0** | OPL2 FM synthesis |

### v0.37.4 — Interactables II (feedback + the remaining specials)

From the v0.35.6 review, §3. **U-10** use-key edge latch (holding E re-fires every tick; must survive tty
autorepeat gaps and the AGNOS kbscan drain) then **U-5** re-using a moving DR door reverses it · switch
textures SW1 ↔ SW2 + the SR revert after 35 tics, and switch / mover / "oof" sounds (**U-9**) · gun-triggered
**46** (E1M2's 26-sector optional area) · donut **9** (E1M2's chainsaw pillar) · doors **16 / 76** (close,
wait 30 s, reopen) · monsters triggering walk lines and opening doors · **U-12** a closing door reverses for
any overlapping body · **W-6** dead player's extra tick · **P-13** chainsaw lights ARMS 6 · **P-15** monster
hitscan hits barrels · **P-16** kills credited at death, not at animation end · **P-17** rocket collision
uses the rocket's own floor and radius.

**AI-1 (found by the v0.35.8 E1M9 probe)**: a chasing monster that loses sight of the player for 100 tics
**gives up and goes back to idle** (`thing_ai_tick`, the "lost sight?" branch) — vanilla never abandons a
target. In a 60-second staged probe of E1M9's closet ambush (player in the launcher room, a noise alert each
second), 6 of the 10 HMP closet monsters teleported in; the other four woke, lost sight in the closet and
gave up before reaching the pad. Fixing it moves every staged `--ai-probe` fingerprint, so it wants its own
behaviour gate.

**Gate**: none — v0.35.8 shipped the teleports and the shared crossing test (`walk_line_cross_side`) that
the monster door / lift lines (4 / 10 / 88) should reuse. Exit: each special on its real line in the
WAD-gated interactables groups, as v0.35.6 did.

### v0.37.5 — Items II

Backpack (type 8, E1M2–M9: max ammo doubled) · the three remaining DOOM1 powerups (invisibility, computer
map, light amplification) with timers — and then they join the items-% count (v0.35.6 §5) · monster drops
(zombieman clip, sergeant shotgun — dropped items give half and never count) · pickup animation and full-bright
frames (**P-19**) · HUD pickup messages and the palette flashes — the bonus flash, the damage red, and the
radiation suit's green (the suit itself shipped in v0.35.8: pickup, 60-second timer, protection; it never
counts toward items %, as in vanilla — and today nothing on screen says it is on).

**Gate**: none (v0.35.8 shipped the damaging floors the suit is for).

### v0.37.6 — Combat cosmetics + a dormant one-liner

**RK-1** the player's rocket flies on the player's collision test (`thing_missile_tick` →
`player_check_position`: radius 16 not 11, steps and headroom from the player's floor not the rocket's z,
stops at `ML_BLOCKING`) — give it its own flight rule as the fireballs have; found by the v0.37.0
playthrough, evidence in `docs/audit/2026-11-11-lockstep-playthrough.md` §4 · BEXP rocket-explosion frames
(a rocket's detonation is still instant — barrels got theirs in v0.35.6) · the
teleport fog's vanilla frame order (v0.35.8 runs TFOG A..J once; vanilla opens A B A B, then C..J) · full
xdeath giblet animation on overkill · animated multi-frame muzzle flash (chaingun/rocket show only frame A —
needs a flash counter decoupled from `weapon_fire_max`) · **G-11** BFG is collectible but unselectable (fix
ships here; play-verification is registered-WAD gated). *(G-10, the diagonal double walk trigger, moved to
v0.35.8 at the v0.35.6 cut — teleporters depended on it — and shipped there.)*

**Gate**: after v0.35.2. Exit: staged-viewpoint PPMs at successive ticks per animation.

### v0.37.7 — Audio + music fidelity

**MUSIC-2** MUS percussion (channel 15 is dropped entirely — E1M1's track is drum-driven, so this is the
high-impact one) · **MUSIC-3** pitch bend + expression/pan controllers · **AUDIO-6** gate the PC-speaker
beep when `audio_dev != 0` (resolve the `sound.cyr`/`audio.cyr` include-order constraint with a shared flag)
· **AUDIO-7** the four 0.30.7 cosmetic nits.

**Gate**: none. Exit: `fuzz_mus` over the new paths + a deterministic PCM dump of E1M1's track.

#### `texture.cyr` Result adoption (was the `4b` slot)

Deferred out of v0.34.9. Typed `texture_get_column` / `texture_init` errors, aligning the texture
boundary with the `Result<T, E>` treatment `wad.cyr` already has. It was slotted into the capacity
cut on the reasoning that every error path was being touched anyway — but the capacity work rewrote
the *allocation* paths while this changes the *call surface* for every consumer, and bundling an API
change into a cut gated on "shareware output must not move" would have muddied both gates.

**Gate**: independent. Exit: byte-identical 9-map A/B (a typed-error refactor must not move pixels)
plus the existing texture asserts re-pointed at the new signatures.

### v0.37.8 — Lighting + plane parity

Sector light specials 1 / 2 / 3 / 8 / 12 / 13 / 17 (108 DOOM1 sectors) and W1 **35** (from the v0.35.6 review — the sector struct is full, so a parallel array) · Closes the last of the v0.28.7 sub-audit: **brightness/lighting A-B vs the COLORMAP reference** (write the
per-light-level PPM diff to `docs/audit/`) · **RC-S8** sprite dimming still uses an ad-hoc `/96` ramp
instead of the vanilla scalelight/zlight model the walls already use · half-pixel (`FRACUNIT/2`) yslope +
column-center offsets · **F_SKY1 floors** treated as sky (rare but legal in PWADs).

**Gate**: after v0.34.7.

**Also carries a v0.34.7 leftover**: no animated texture or flat is visible from any of the 9 spawn
viewpoints (E1M1's blue pool is FLAT14, not NUKAGE), so the SLADRIP animation fixed in v0.34.7 is
gated by WAD-gated unit asserts rather than the PPM sweep. Stage a viewpoint onto a SLADRIP wall
here, where staged-viewpoint work already lives, and add it to the captured set.

### v0.37.9 — Engine-invariant audit (verification-first)

The original Black Book sub-audits, deliberately run **after** the gameplay arc so they assert the shipped
engine rather than one mid-rewrite: BSP traversal invariants (`bsp_point_on_side` parity, front-to-back walk
order) · subsector containment sweep · wall-slide collision parity · blockmap cell-list parity on E1M6 (the
C3 bounds half shipped in 0.33.8 — only the parity half remains) · visplane budget stress (E1M9 + max
things, `plane_dropped` stays 0) · **G-13** sector-0 degenerate leaf → −1 plus the caller sweep the
containment audit produces.

**For the `bsp_point_on_side` parity item** (from bsp 1.3.2's notes; v0.36.3 took 1.3.2 with the side test proven
unchanged for doom's nodes, and 1.3.3 answers the same): bsp's side test puts a point exactly on the partition line on the front side, where
vanilla DOOM puts it on the back, and it shifts differently before multiplying, so doom has never been bit-exact
with vanilla there. Measure how often a real view or thing position lands exactly on a partition: spawn points are
whole world units and many partitions are axis-aligned. Then decide between matching vanilla and documenting the
difference. Either fix moves pixels, so it needs its own capture gate.

**Left open by the v0.36.2 audit** ([`2026-11-08-code-audit.md`](../audit/2026-11-08-code-audit.md) §4): a weapon pickup re-opens the fire gate (at most one early shot) · the non-monster death countdown in `thing_ai_tick` looks unreachable · back-facing segs are not culled and fully occluded segs still use plane and drawseg slots (measure with the visplane stress above) · `map_alloc`, `music_init` and `input_init` still assume their allocations succeed · BSP recursion depth on the AGNOS stack is unmeasured.

**Gate**: after v0.35.2. Exit: new assert groups per item — this cut's deliverable *is* tests.

---

## v0.37.10–v0.40.0 — Desktop, input, and synthesis

The window is cylander's: what these need of the window itself is asked for there, and what DOOM does with it is done here.

| Release | Theme | Contents |
|---|---|---|
| **v0.37.10** | Desktop present polish | **WF-4** aspect-correct (1.2× vertical) + fill-to-window modes · **WF-3** HiDPI / fractional scale (`set_buffer_scale`, `wp_fractional_scale_v1` + viewporter) · **WF-7** re-present in the death-wait loop so the death frame rescales. WF-3 is on cylander's roadmap; WF-6, the wire handlers, went with DOOM's own client. Independent of the entire gameplay arc. |
| **v0.38.0** | **Mouse / pointer input** (WF-1) | The last input mode DOOM expects on a desktop. cylander's `CYL_EV_MOTION`, `CYL_EV_BUTTON` and `CYL_EV_WHEEL` → turn/fire/use through the existing bitmask flags; mouse-look needs a pointer that stays in the window (`zwp_relative_pointer` + `zwp_pointer_constraints`, and the same on setu), which cylander does not have; a sensitivity option following the Sound-menu live-preview pattern. **After v0.37.10** (desktop present polish) — the seam must be settled first. |
| **v0.39.0** ⭐ | **Native X11 backend** (WF-5) | *Critical path.* An X11 half of cylander beside its Wayland and setu ones, MIT-SHM or PutImage; DOOM then opens it with the call it has. Closes the v1.0.0 "multiple display backends" item. |
| **v0.40.0** | **OPL2 FM synthesis via GENMIDI** | The biggest remaining fidelity win and a genuinely large module: GENMIDI parsing (GM → 2-op OPL2 patches incl. the percussion bank), an OPL2 emulator (operator FM, ADSR, feedback) in pure 16.16, routing the MUS sequencer into OPL channels, and OPL rhythm mode replacing the percussion stand-in MUSIC-2 adds in v0.37.7. **After v0.37.7.** |

---

## v1.0.0 — Ship

**Blocked only on v0.39.0 (X11).** Item 1's evidence shipped in v0.37.0 (the scripted playthrough). Checklist items 4 (runs on AGNOS), 5 (runs on /dev/fb0) and 6 (in
the AGNOS initrd) already ship — correct them to ✅ with their evidence at tag time, and fold item 2 (X11)
into v0.39.0 as one row rather than two.

> ✅ **2026-12-29 — "runs on AGNOS" is the whole screen (blit#39) and a window of aethersafha's**, the latter proven in QEMU on a plain
> kernel. What follows is why that took until now.
>
> ⛔ **Corrected 2026-08-03 — "runs on AGNOS" means `PM_FB0` (blit#39 fullscreen) ONLY.** The `PM_SETU`
> windowed backend has no honest agnos proof: its TCP-on-loopback transport is retired as the wrong
> primitive for a local display protocol, and the smokes that showed doom as a window built their
> kernel with the now-deleted `AETHERSAFHA_SETU_SELFTEST` hook (`net_ip = 0x7F000001`). Do not tick an
> AGNOS-setu box on that evidence. (Other clients *did* connect un-rigged once `net_src_for` landed in
> agnos 1.56.34 — QEMU `-smp 1`, 2026-08-02 — but doom was not one of them, so nothing here changes.) Since v0.36.1 the vendored client rides the agnos channel band (setu 0.9.2 now), so what is missing is the proof: doom launched by the compositor and presenting over that channel — agnos `planning/ipc.md`
> §9-§10.

Ship criteria: a full E1M1→E1M8 playthrough under skill_normal on **each** shipping backend (fb0,
Wayland, X11, and AGNOS's desktop since its proof above) — v0.37.0's `--lockstep` renders every frame but
presents none, so this needs it to present through the selected backend while lock-stepped (`framebuf_flip`
returns early today; the harness itself is backend-agnostic); the full CLAUDE.md closeout pass (every `tests/*.tcyr`, bench vs the prior
closeout, `CYRIUS_DCE=1` NOP-sled recorded, security re-scan, clean-from-scratch build); and tag-time doc
truth across VERSION, `cyrius.cyml`, the CHANGELOG header, `state.md`, `completed-phases.md` and the tag.

---

## Holding groups — blocked, not scheduled

These are **not** interleaved above on purpose: each needs something that does not exist yet, and mixing
them into the release plan is what made the previous roadmap unreadable.

### HOLD-A — registered-WAD gated

Needs a registered DOOM.WAD on the box **and** v0.34.9 shipped. Neither alone is sufficient — without the
capacity lift the WAD does not load intact.

Blazing/turbo door + lift speed (specials 117/118/122/70/71 run at base speed; needs a per-thinker speed
field) · **F331-1** Baron BAL7 fireballs (shareware has no BAL7 sprites, so barons stay melee-only) ·
**G-11** BFG play-verification (thing type 2006 is registered-only) · **RC-G8 L6b** WILV intermission level
names past episode 1 · episodes 2–3, which are the first real exercise of every cap raised in v0.34.9 · the
other episodes' boss rules (E2M8 / E3M8 end the level, E4M6 opens a door, E4M8 lowers a floor — v0.35.8
implements E1M8's) and their finales (VICTORY2, the bunny scroll, the Ultimate ending; `finale.cyr` already
picks CREDIT over HELP2 when an E4M1 exists, unexercised without that IWAD).

### HOLD-B — hardware gated

**F-R5** 24-bpp / 8-bpp `/dev/fb0` panels hit the 32-bpp blit (1-byte row overrun on 24-bpp) — needs a
non-32-bpp panel · **AGNOS blit#39 vsync watch** — the per-frame present has no timing guard; if the kernel
ever blocks to vblank on real iron the frame budget changes · **MUSIC-5** `MUS_AMP_SHIFT`/`music_volume` are
blind defaults, need a real jack · **AUDIO-5** device-pick heuristic identifies the analog codec purely by
"device 0 has a capture sibling", which snd-aloop/dummy can win (also upstream-gated: vani 1.3.2 has no call that
names the card).

### HOLD-C — upstream gated

**WF-2** GPU present. The kernel half exists: the mabda that cyrius bundles (4.5.4 at 6.7.24) exports and imports
dmabuf handles. What is left is doom's own work, a mabda dependency and a way for cylander to hand over frames from
the GPU, which is on its roadmap. It waits on that work now, not on upstream.

> **`CYRIUS_IR=3` is still not for a release build.** Re-measured at v0.37.1 on 6.7.24: every capture and every
> `--ai-probe` line is identical to the default build's, plain and release, and the suite passes in full (6.5.4
> failed three weapon-fire assertions and drew all nine maps differently). It makes the release binary 4,096 bytes
> smaller. cyrius lists rare miscompiles under it that were fixed only in 6.8.0, so look again when the pin
> reaches 6.8.x.

### HOLD-D — post-v1.0.0

PWAD support (needs its own P(-1) security pass on malicious-PWAD vectors) · network multiplayer via majra ·
Wolfenstein 3D raycaster mode · WF-2 GPU present (HOLD-C has what it needs).

---

## Dropped — do not re-add

Listed once so they stop costing review attention every cut.

| Item | Why |
|---|---|
| **yukti `sys_stat` dup-fn cleanup** | REFUTED — the stdlib list has no yukti; vani is vendored. Never fired under any pin. |
| **mabda 3.0 fold / bayan-ganita carve** | REFUTED — doom uses no JSON/TOML. No-op. |
| **F26 automap line pre-clip** | Refuted 2026-07-17 — measured negligible; the automap is not in the play loop. |
| **`lib/random.cyr` adoption** | Opt-in only, never wanted; doom's `p_random` is vanilla-faithful by design. |
| **48000 Hz audio fallback** | Already shipped — 48000 is the preferred rate with a working fractional upsampler. |
| **Per-sound peak normalization** | Contradicts the deliberate faithful-loudness choice. |
| **v0.28.8 as a slot** | Superseded — absorbed into the OP items (F12→OP-7, F15→OP-5's resolver, F26 dropped). |

> **Correction worth keeping**: v0.29.x item 7 (F22 perspective-correct U/depth) was marked DONE-in-0.28.4,
> but that implementation **no longer exists** — TX-1/TX-2 deleted exactly that screen-space lerp in v0.34.2
> and replaced it with a per-column world-space ray-cast. The *property* holds; the cited code does not.

---

## AgentWorld / DOOM crossover

See [`roadmap-crossover.md`](roadmap-crossover.md) — secureyeoman spatial threat visualization via the DOOM engine.
