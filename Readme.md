# AHK Cubase Hacks 
author: aaloco

Can be launched individual or start the AHKCubaseHacks.ahk to start all scripts.

## Installation

Install loopMIDI and AutoHotkey. Make Midi Loop start automatic and minimized and create a virtual MidiDevice named "CubaseGeneric".
Press WIN+R enter shell:startup and copy a Shortcut to the AHK Script you want to start. 

## CubaseGeneric

This can send midi to a CubaseGeneric controller. You need to have midiloop installed and create a virtual MidiDevice named "CubaseGeneric"

### Hotkeys

F11: Launches ControlRoom Insert 1
F12: Launches ConotrolRoom Insert 2

## InsertFX

Inserts VST on first/next free slot. Works only when Channeltab is open. 

### Hotkeys
STR+F: Inserts FX


## Libs Used
MIDIv2.ahk

findText
