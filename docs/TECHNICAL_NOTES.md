# Technical Notes

## Target platform
Android, landscape orientation, official Friday Night Funkin' V-Slice. The mod uses Polymod, not Psych Engine Lua.

## Mod metadata
- Root file: _polymod_meta.json
- Current API template: 0.8.0
- The exact api_version must be confirmed against the installed Android FNF build before packaging.

## Character
- Playable character ID: eouser
- Data: data/characters/eouser.json
- Render type: Sparrow atlas.
- Required assets: images/characters/eouser.png and images/characters/eouser.xml.
- The idle and singing references exist, but the atlas and directional animation frames are still to be built. Current JSON is a schema draft, not proof that the character loads.

## Songs and levels
V-Slice uses data/songs/<song-id>/ metadata/chart files and songs/<song-id>/ OGG audio. Charts should be created/imported through the official Chart Editor and exported as FNFC. Psych Engine chart JSON is not compatible.
Story level data belongs in data/levels/.

## Terminal and Game Over variant
The terminal's command contract is in data/terminal/eouser-terminal.json. The old Psych Lua interface is removed. A V-Slice scripted UI and Android soft-keyboard integration still need implementation against the exact game build. DarkExplorer's 0.1% chance and the manual override require a tested Game Over state hook.

## Android verification checklist
1. Confirm the installed game version and matching Polymod API version.
2. Install the mod through the game's supported mods/data-folder workflow.
3. Verify EoUser appears in the character registry.
4. Test all animations, note hits/misses, health icon, pause, and Game Over.
5. Test Easy chart, Freeplay, Story Mode, touch controls, audio sync, and device stability.
6. Verify terminal text entry using the Android software keyboard.
7. Only then label a release playable.
