# V-Slice migration

The project is now structured as an official Friday Night Funkin' V-Slice / Polymod mod, not a Psych Engine mod.

## Target and metadata
- Polymod metadata: `_polymod_meta.json`
- API template: `0.8.0` (must be checked against the exact installed Android game build before release)
- Mod version: `0.2.0`
- Character registry: `data/characters/eouser.json`
- Story level registry: `data/levels/eouser-first-steps.json`

## Important asset limitation
The character JSON is a V-Slice schema draft. The PNG/XML Sparrow atlas at `images/characters/eouser.png` and `images/characters/eouser.xml` still must be generated from the artist's two supplied images and committed. Until those assets exist and the game loads them, EoUser is not yet selectable/playable. The two drawings are not a complete directional animation set; the singing reference is temporarily assigned to all four sing directions in the draft.

## Song migration
Psych Engine chart JSON is not compatible with V-Slice. Recreate/import the chart using the official Chart Editor, save as FNFC, then extract its metadata/chart and OGG files into:
- `data/songs/first-meeting/`
- `songs/first-meeting/`

No old Psych chart is being represented as a valid V-Slice chart.

## Terminal migration
The old `DevTerminal.lua` belonged to Psych Engine and has been removed. The V-Slice terminal is specified in `data/terminal/eouser-terminal.json`, but a working HScript/CPPIA UI and Android keyboard text-input path have not yet been implemented or tested. Do not use Psych Lua callbacks or assume a generic Android keyboard API.

## Game Over / DarkExplorer
The artist-supplied alternate artwork is designated as the DarkExplorer Game Over variant. The 0.1% roll and the terminal override are design requirements only until a V-Slice Game Over state hook is implemented and tested.
