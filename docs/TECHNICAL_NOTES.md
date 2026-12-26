# Technical Notes

## Target platform

Android phones in landscape orientation. The first release must support touch controls and avoid requiring a physical keyboard.

## Engine investigation

The official Codename Engine site currently lists stable downloads for Windows, macOS, and Linux, not Android. Community mobile ports exist, but they are separate projects and may be experimental. For that reason Codename Engine is not the first-release target.

Prototype with a Psych Engine mobile fork, initially evaluating:
- https://github.com/funkinjirachi/FNF-Psychmobile
- https://github.com/klornothiz-ai/FNF-PsychEngine-Android

These are community projects, not official FNF releases. Before choosing one, verify its current source, license, supported Android version/ABI, mod folder format, touch controls, and whether its build workflow succeeds. Pin an exact commit; do not rely on a moving main branch.

## Characters

- Player: Boyfriend (BF), using the compatible engine's own base-game character assets.
- Opponent: EoUser, based on the two user-provided reference images.
- EoUser needs an engine-compatible Sparrow/TexturePacker atlas (or the format required by the chosen fork): idle, singLEFT, singDOWN, singUP, singRIGHT, miss animations, and health icon. The two supplied images are references, not a complete animation atlas.

## Audio

All included tracks must be original or properly licensed. Existing songs from VS Impostor and the Among Us Drip remix are references only unless permission is obtained. Keep editable project sources and export audio in the exact format required by the pinned engine.

## Charts and difficulty

Start with one short original song and one chart. Provide Easy, Normal, and Hard chart variants where supported. Easy should have fewer notes and generous timing, so the campaign is playable for beginners. Validate BPM, note timestamps, note ownership, and audio synchronization in-game.

## Android testing checklist

1. Build/install on a real Android device.
2. Confirm landscape orientation and touch controls.
3. Launch the mod and load its first song.
4. Verify BF and EoUser animations, notes, health, pause, and results.
5. Test Easy mode and Freeplay.
6. Check memory use, audio sync, and app stability.
7. Record the exact engine commit and device/build details.

A repository scaffold or successful CI compile alone does not count as a playable release.
