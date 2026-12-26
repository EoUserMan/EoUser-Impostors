# Technical Notes

## Engine decision
Codename Engine is the preferred candidate, pending verification of:
- A stable release suitable for mod development
- The exact mod directory and metadata format
- Supported chart and song data formats
- Supported scripting language and API
- Build and packaging requirements

Do not assume that generic folders in this repository are already a valid engine mod. Once the engine version is pinned, add the official required metadata and convert this scaffold to the exact supported layout.

## Audio
Keep editable project sources where practical and export game-ready audio in the format required by the pinned engine version. All music must be original or properly licensed.

## Charts
Store charts separately from source audio. Validate note timing, BPM changes, difficulty labels, and character ownership in-game.

## Testing
For every playable milestone:
1. Build with the pinned engine version.
2. Launch the mod using the engine's documented workflow.
3. Test every chart at its intended difficulty.
4. Check animation offsets, camera framing, audio sync, and transitions.
5. Record known issues in the issue tracker.
