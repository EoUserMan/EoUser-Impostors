# FNF: EoUser's Impostor

An original Friday Night Funkin' fan-mod inspired by the EoUserAmong channel and its Among Us universe.

**Project credits:** EoUser · EoUserAmong · Brazilian project 🇧🇷

## Project status

Prototype v0.1 content has been assembled for **Android/mobile FNF** using a Psych Engine 0.7.x-style mod layout. EoUser is the playable lead; Boyfriend (BF) is no longer the required protagonist and can appear as a guest/rival if desired. The first package contains one Easy chart (First Meeting), a 57.6-second original demo instrumental, the EoUser character definition/atlas, and a Story Mode week manifest.

The ZIP is a mod folder, **not an APK**. It has not yet been runtime-tested on the user's exact Android FNF build. Compatibility depends on the installed mobile fork and whether it supports external Psych 0.7.x mods. The supplied singing reference is currently reused for all four directions; full directional animation and pixel-art cleanup remain future work. See `docs/ANDROID_PROTOTYPE.md`.

## Engine direction

The previous Codename Engine plan is no longer the primary mobile target: its official download page currently lists desktop builds, while community Android ports exist separately. The project will prototype against a Psych Engine mobile fork, then pin a specific commit after checking its license, mod format, and build reliability. See `docs/TECHNICAL_NOTES.md`.

## Planned campaign

| Week | Theme | Planned tracks |
|---|---|---|
| Week 1 — The Crewmate | First encounter aboard The Skeld | First Meeting, Suspicious, Ejected |
| Week 2 — EoUser | The channel's Among Us identity | 16, 28, Impostor |
| Week 3 — The Imitator | A mysterious copycat | Copycat, The Unknown, Final Vote |

Additional bonus/Freeplay references are listed in `docs/SOUNDTRACK_PLAN.md`.

## Repository layout

- `docs/` — story, art direction, soundtrack plan, milestones, and technical decisions
- `assets/characters/` — character concepts, sprites, and icons
- `assets/stages/` — backgrounds and stage assets
- `assets/songs/` — original music and audio exports
- `assets/images/` — menus and other graphics
- `assets/dialogue/` — dialogue portraits and text
- `data/charts/` — note charts
- `data/weeks/` — campaign/week definitions
- `data/scripts/` — mod scripts

## Development principles

1. Use original artwork, music, dialogue, and code wherever possible.
2. Keep the classic FNF pixel-art look and readable mobile gameplay.
3. Build and test on an Android-compatible engine before claiming compatibility.
4. Do not include copyrighted game assets from other projects.
5. Keep the mod separate from the base game's files.
6. Make difficulty options accessible; an easier mode is planned.

## Credits and permissions

Songs from other FNF mods and the Among Us Drip track are references for mood and inspiration, not cleared audio assets. Their original recordings will not be bundled unless the respective rights holders grant permission. The released soundtrack will use original compositions or properly licensed tracks.
