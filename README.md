# FNF: EoUser's Impostor

An original Friday Night Funkin' fan-mod starring EoUser as the playable character.

**Project credits:** EoUser · EoUserAmong · Brazilian project 🇧🇷

## Engine and format

The project has migrated to the official **Friday Night Funkin' V-Slice / Polymod** mod format. The root _polymod_meta.json declares API template 0.8.0; this must be matched to the exact Android game version before release.

- Character data: data/characters/eouser.json
- Story level: data/levels/eouser-first-steps.json
- Terminal command specification: data/terminal/eouser-terminal.json
- Migration notes: docs/VSLICE_MIGRATION.md

## Current status

**V-Slice scaffold migrated — not yet playable.**

This is not yet a playable mod or APK. The character data is drafted, but its Sparrow PNG/XML atlas still needs to be built from the artist's drawings. The V-Slice song chart/audio must be created or imported using the official Chart Editor FNFC workflow. The former Psych Engine Lua terminal has been removed; the V-Slice terminal and Android text input are not implemented yet.

## Campaign plan

| Week | Theme | Planned tracks |
|---|---|---|
| Week 1 — First Steps | EoUser's first rhythm battles | First Meeting, Suspicious, Ejected |
| Week 2 — EoUserAmong | Channel references | 16, 28, Impostor |
| Week 3 — The Imitator | A mysterious copycat | Copycat, The Unknown, Final Vote |

## Creative and technical rules

1. EoUser is the playable lead. BF may appear as a guest/rival.
2. Preserve the artist's original design and credit the artist when their preferred credit name is provided.
3. Use original or properly licensed music only.
4. Keep Android touch gameplay and an accessible Easy difficulty as release requirements.
5. Do not claim compatibility until the mod is loaded and tested in the target Android game build.

See docs/VSLICE_MIGRATION.md for the exact remaining work.
