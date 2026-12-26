# Rare EoUser Game Over variant

The user's newly supplied artwork (navy hat, green star glasses, white outfit) is a special alternate appearance shown only when EoUser loses.

- Exact probability: 0.1% (1 in 1,000) per Game Over screen.
- Roll once when the Game Over screen starts, not continuously and not once per frame.
- On success, use `eouser-special-gameover`; otherwise use the normal EoUser Game Over appearance.
- Asset target: `mod/images/characters/eouser-special-gameover.png`.

The image is currently recorded as the intended asset, but its binary PNG has not yet been committed to the repository. The actual swap must be wired to the selected Android engine's Game Over substate hook and tested in-game before this feature can be called functional.
