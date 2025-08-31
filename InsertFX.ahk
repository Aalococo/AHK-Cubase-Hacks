;  Author  : aaloco
;  Version : 1.0
;  Date    : 2025-08-26

#Include libs/findText.ahk

CoordMode "Mouse"
CoordMode "Pixel"

; Fixed Offsets (might need to be changed on different resolutions)
OffsetFromImageDetectionX := 125
OffsetFromImageDetectionY := 35
offsetInsertSlotsY := 30

; color definitions
ColorEmptyInsertSlot := 0x222426
ColorFilledInsertSlot := 0x247187

#HotIf WinActive("ahk_exe Cubase14.exe")   ; adjust EXE if needed
^f::
{
    FindInsert()
}

#HotIf

FindInsert(){

  Text:="|<>*155$41.zzzzzzz7zzzzzyDzzzzzwTzzzzzszzzzzzlW7UsC9X041UA3668uC8SAQEQ0FwMsk80XsllsFz7lXWs1qDX741UAT6C87UMzzzzzzzw"

  if (ok:=FindText(&X, &Y, 70-150000, 503-150000, 70+150000, 503+150000, 0, 0, Text))
  {
    ; save mouse position
    MouseGetPos &origX, &origY

    ; Call InsertFX() with position of the first slot
    InsertFX(X + OffsetFromImageDetectionX, Y + OffsetFromImageDetectionY)

    ; restore original mouse position
    MouseMove origX, origY, 0
  }
}

InsertFX(x, y) {

    ; get the pixel color at the insert slot position
    color := PixelGetColor(x, y, "RGB")

    ;MsgBox "Color at (" x "," y "): got " Format("0x{:06X}", color)
  
    ; check if the color matches
    if (color = ColorFilledInsertSlot) {
        ;Call InsertFX() with the position of the next slot
        InsertFX(x,y+offsetInsertSlotsY)
    }
    else if (color = ColorEmptyInsertSlot) {
        ; Click on the first slot
        MouseMove x,y
        sleep 10
        Click "Left"
    }    
    else {
        ;MsgBox "Inserts Closed Color at (" x "," y "): got " Format("0x{:06X}", color)

        ; open Inserts
        MouseMove x-10, y-offsetInsertSlotsY
        Sleep 10
        Click "Left"
        
        ; wait for Cubase to repaint (adjust ms if needed) and restart 
        Sleep 100  

        FindInsert()
    }
}
