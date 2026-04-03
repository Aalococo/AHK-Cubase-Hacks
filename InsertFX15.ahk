;  Author  : aaloco
;  Version : 1.0
;  Date    : 2025-08-26

#Include libs/findText.ahk

CoordMode "Mouse"
CoordMode "Pixel"

; Debug toggle
DebugEnabled := true

; Fixed Offsets (might need to be changed on different resolutions)
offsetInsertSlotsY := 30
OffsetDetectionArrowXOpen := 156
OffsetDetectionArrowYOpen := 35


; color definitions
ColorArrow := 0xC8C8C8 

; FindText References
ClosedInserts:="<>*159$62.zzzzzzzzzzzzzzkzzzzzzzzzwDzzzzzzzzz3zzzzztzzzkzzzzzy7zzwA8T0w7UTzz303UC0s1zzkk0kn3607zwA44DVlU7zz33V0s0M7zzkksM2067zzwAC70Vzbzzz33Vy8CTzzzkksHX07zzzwAC40k1zzzz33V0T0zzzzzzzzzzy"
OpenInserts:="<>*158$51.zzzzzzzzzzzzsTzzzzzzz3zzzw0DzsTzzzU3zz3zzzy0TzsMEy1k7zz303UD0zzsM0MNsDzz3113zVzzsMQ87wTzz33VUDnzzsMQC1yzzz33VyDzzzsMQ9lzzzz33V0DzzzsMQ83zzzzzzzzw"

#HotIf WinActive("ahk_exe Cubase15.exe")   ; adjust EXE if needed
^f::
{   
    Dbg("^f pressed")

    ; save mouse position
    MouseGetPos &origX, &origY
    Dbg("Saved mouse pos: " origX "," origY)

    FindInsert(0)

    ; restore original mouse position
    MouseMove origX, origY, 0
    Dbg("Restored mouse pos")
}

#HotIf

; Enable for debugging
; F2::Reload

FindInsert(breakFlag){
  Dbg("FindInsert called. breakFlag=" breakFlag)

  if (ok:=FindText(&X, &Y, 7, 333, 279, 889, 0, 0, OpenInserts))
  {
    Dbg("Open inserts detected at: " X "," Y)
    InsertFX(X+OffsetDetectionArrowXOpen,Y+OffsetDetectionArrowYOpen)
  }
  else if (ok:=FindText(&X, &Y, 7, 333, 279, 889, 0, 0, ClosedInserts))
  {
    Dbg("Closed inserts detected at: " X "," Y)
    if(breakFlag){
        Dbg("Break flag hit while trying to open inserts")
        MsgBox "Something went wrong could not open inserts"
        return
    }
    ; Click on Inserts
    MouseMove X,Y
    Click
    Dbg("Clicked inserts panel to open")
    ; move mouse away (to prevent hover look) and search again for insert
    MouseMove X+200,Y
    sleep 30
    Dbg("Retrying FindInsert after opening panel")
    FindInsert(1)
  }
  else {
    MsgBox("FindText found nothing")
  }

}


InsertFX(x,y) {
    Dbg("InsertFX checking slot at: " x "," y)
    
    color := PixelGetColor(x, y, "RGB")
    Dbg("Pixel color at (" x "," y "): " Format("0x{:06X}", color) " expected: " Format("0x{:06X}", ColorArrow))

    if (color = ColorArrow){
        Dbg("Slot occupied, moving to next")
        InsertFX(x,y+offsetInsertSlotsY)
    } else {
        Dbg("Free slot found, clicking")
        MouseMove x-20,y
        Click
    }
}

Dbg(msg) {
    global DebugEnabled
    if !DebugEnabled
        return
    OutputDebug "[InsertFX15] " msg
    ToolTip "[InsertFX15] " msg, 10, 10
    SetTimer () => ToolTip(), -900
}
