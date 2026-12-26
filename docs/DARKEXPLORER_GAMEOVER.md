# EoUser Game Over appearances

- The new black-suited image supplied by the creator is the normal EoUser death appearance. It is assigned to the character's firstDeath, deathLoop, and deathConfirm animations.
- The earlier blue-hat / green-star image is kept as DarkExplorer artwork.
- Desired rare chance: 0.1% (1 in 1,000) when no terminal override is active.
- Desired command: /set EoUser DarkExplorer, applying once on the next Game Over.

The rare random selector and terminal override still require a V-Slice scripted Game Over hook. The current JSON and PNG assets alone do not implement random selection.
