# FNF: EoUser's Impostor

An original Friday Night Funkin' fan-mod inspired by the EoUserAmong channel and its Among Us universe.

**Project credits:** EoUser · EoUserAmong · Brazilian project 🇧🇷

## Project status

Early development. The target is **Android/mobile FNF**, with touch controls and landscape gameplay. Boyfriend (BF), the blue-haired protagonist, remains the playable lead. EoUser is an opponent. The user's two character images are the visual reference for EoUser's idle and singing poses.

The repository currently contains project planning and technical setup only. It is **not yet a playable mod or APK**. Audio, engine-compatible sprite atlases, chart files, stage assets, and an Android test build still need to be produced and tested.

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
