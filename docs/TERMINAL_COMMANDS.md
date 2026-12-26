# EoUser developer terminal — V-Slice specification

Target engine: official Friday Night Funkin' V-Slice / Polymod.

The terminal is intended as an in-game developer/testing overlay. It is not a device shell and must not execute operating-system commands, arbitrary HScript, or eval input.

## Commands
- /set EoUser DarkExplorer — force DarkExplorer for the next Game Over only.
- /set EoUser Normal — force normal appearance for the next Game Over only.
- /chance EoUser — display the configured 0.1% random chance.
- /help — show the allowlisted command list.
- /clear — clear any pending appearance override.

## Android UI requirements
- Open and close using touch controls.
- Provide a real editable text field.
- Bring up the Android software keyboard.
- Show a visible command result / error message.
- Parse only exact supported commands and reject unknown input.

## Status
Specification only. The previous Psych Engine Lua UI has been deleted because it is incompatible with official V-Slice. The HScript/CPPIA implementation and Android text-input bridge still need to be developed against the exact installed Android build.
