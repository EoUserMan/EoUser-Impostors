# DarkExplorer Game Over appearance

The latest user-supplied artwork is the official EoUser death / Game Over appearance, named **DarkExplorer**.

- Asset path in the mod: `mods/eouser-impostor/images/characters/eouser-special-gameover.png`
- Source package: `EoUser_DarkExplorer_GameOver_Asset.zip` (asset ZIP supplied in the conversation)
- Normal EoUser remains the playable character during the song.
- On Game Over, show this image as the death-screen character artwork.
- Random appearance chance: 0.1% (1 in 1,000) when no override is queued.
- Terminal override `/set EoUser DarkExplorer` forces DarkExplorer on the next Game Over and is consumed once.
- `/set EoUser Normal` forces the normal death appearance once.

## Implementation status

The image asset is packaged for import, but is not yet committed as a binary file in the GitHub repository. The Game Over state hook and random selection are not implemented or tested yet.
