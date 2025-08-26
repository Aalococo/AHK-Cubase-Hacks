;  Author  : aaloco
;  Version : 1.0
;  Date    : 2025-08-26

#Include libs/MIDIv2.ahk
MIDI := MIDIv2()

; Get the MIDI Out device ID from helper function
myOutputName := "CubaseGeneric"      ; Change this to the name of your MIDI Out port
myOutputID := GetOutputDeviceByName(myOutputName)

; --- Only active in Cubase ---
#HotIf WinActive("ahk_exe Cubase14.exe")   ; adjust EXE if needed
F11::MIDI.SendControlChange(10,127,1)
F12::MIDI.SendControlChange(11,127,1)
#HotIf

; Open MIDI Out
MIDI.OpenMidiOut(myOutputID)

; 🔍 Helper function to look up MIDI port by name
GetOutputDeviceByName(name) {
    outputDevices := MIDI.GetMidiOutDevices()
    Loop outputDevices.Length
        if outputDevices[A_Index] = name
            return A_Index - 1
    MsgBox("Output device: " name " is not available.")
    ExitApp
}