# EoUser developer terminal — planned feature

Commands planned:
- `/set EoUser DarkExplorer` — force DarkExplorer on the next Game Over.
- `/set EoUser Normal` — force normal EoUser on the next Game Over.
- `/chance EoUser` — display the 0.1% random chance.
- `/help` — list supported commands.
- `/clear` — clear a pending override.

**Status in v0.1.0:** not implemented. There is no in-game terminal UI, command parser hook, or Android soft-keyboard input yet. The earlier Psych Engine Lua prototype was removed because it is incompatible with official V-Slice. The feature needs a tested V-Slice HScript module and Android input integration.
