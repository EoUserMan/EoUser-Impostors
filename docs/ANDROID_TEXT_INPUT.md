# Android text input for the V-Slice terminal

The target is the official Friday Night Funkin' Android app using V-Slice / Polymod. The former Psych Engine Lua terminal has been removed and must not be reused.

The terminal needs an editable text field that opens the Android software keyboard, accepts a command, and submits it to the allowlisted parser.

## Required implementation
1. Confirm the exact installed V-Slice game build and its scripting API version.
2. Use a V-Slice-supported scripted UI/input route or add a native bridge only if the modding API cannot expose Android text input.
3. Parse only the documented commands in data/terminal/eouser-terminal.json.
4. Display command results and dismiss the keyboard cleanly.
5. Test on a real Android device.

## Current status
Not implemented. The terminal JSON is a command specification only. Do not claim the text field or Android keyboard works until tested on the target game build.
