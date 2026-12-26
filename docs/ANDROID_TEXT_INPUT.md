# Android terminal text input

The terminal needs a real editable field that opens the Android soft keyboard, accepts a command, and submits it to the allowlisted parser.

A Lua-only Psych Engine mod cannot reliably force the Android IME to appear on every mobile fork. HaxeFlixel input widgets have historically had Android soft-keyboard limitations; the engine's Android build may need a native input bridge. Some Psych Engine mobile builds also disable `runHaxeCode` / HScript.

## Required implementation
1. Confirm the exact Android FNF engine/fork and version.
2. Use that build's supported text-input API or add a native Android soft-keyboard bridge to the engine source.
3. Keep the terminal command parser allowlisted; never execute arbitrary Lua, Haxe, shell, or OS commands.
4. Submit entered text to the allowlisted parser and display success/error feedback.
5. Test on a real Android device with the soft keyboard.

## Current status
The terminal's tap-command UI exists as a prototype. Free-form text input and native Android keyboard invocation are not yet implemented, because the target engine build is unknown. Do not mark this feature complete until the keyboard is confirmed to open and commands are accepted on-device.
