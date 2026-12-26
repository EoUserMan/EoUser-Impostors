# In-game developer terminal

The mod includes a developer terminal for testing gameplay features. It is opened from the pause menu (Android touch button) and accepts only documented mod commands. It is not a device shell and cannot execute Android, Linux, or filesystem commands.

## Command

`/set EoUser DarkExplorer`

Effect:
- Sets the pending Game Over appearance for EoUser to `DarkExplorer`.
- The appearance is applied the next time EoUser dies / the Game Over screen is entered.
- This explicit override bypasses the 0.1% random roll for that next death.
- After it is consumed, the override resets, and later deaths use the normal 0.1% random chance.

## Additional test commands

- `/set EoUser Normal` — force the normal appearance on the next Game Over.
- `/chance EoUser` — show the configured rare chance (0.1%).
- `/help` — list supported commands.
- `/clear` — clear pending appearance overrides.

## Validation and safety

- Parse commands using an allowlist; unknown commands show an error.
- Accept only known character and variant IDs.
- Never pass terminal input to a shell, Lua eval, Haxe eval, or arbitrary code execution.
- Show command result feedback in the terminal.
- On Android, provide an on-screen keyboard-friendly input and close button.

## Implementation status

This file defines the command behavior. The UI, parser, and Game Over hook still need to be implemented and tested against the exact Android engine/fork. The DarkExplorer PNG must be included in the mod assets before the variant can render.

## UI implementation status

A first touch-oriented Lua UI has been added at `mod/scripts/DevTerminal.lua`.
It opens from the on-screen TERMINAL button or F2 on a physical keyboard and offers
tap buttons for the documented commands. The DarkExplorer and Normal actions set
the `eouserNextGameOverVariant` mod variable. This is an interface prototype:
free-form text entry / Android keyboard support is not implemented yet, and the
Game Over screen still needs a hook that consumes this variable and loads the
corresponding image. It must be tested on the exact Android engine build.
