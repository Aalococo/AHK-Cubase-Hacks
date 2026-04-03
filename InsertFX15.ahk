;  Author  : aaloco
;  Version : 1.0
;  Date    : 2025-08-26

#Include libs/findText.ahk

CoordMode "Mouse"
CoordMode "Pixel"

; Activate to adjust offsets
LearnMode := false

; Fixed Offsets (might need to be changed on different resolutions)
offsetInsertSlotsY := 35

; has to be the offset from where insert fx is found to the grayish 
; arrow of the first filled Insert slot 
OffsetDetectionArrowXOpen := 187 
OffsetDetectionArrowYOpen := 40


; color definitions
ColorArrow := 0xC8C8C8 

; FindText References
ClosedInserts:="<>*159$62.zzzzzzzzzzzzzzkzzzzzzzzzwDzzzzzzzzz3zzzzztzzzkzzzzzy7zzwA8T0w7UTzz303UC0s1zzkk0kn3607zwA44DVlU7zz33V0s0M7zzkksM2067zzwAC70Vzbzzz33Vy8CTzzzkksHX07zzzwAC40k1zzzz33V0T0zzzzzzzzzzy"
OpenInserts:="<>*158$51.zzzzzzzzzzzzsTzzzzzzz3zzzw0DzsTzzzU3zz3zzzy0TzsMEy1k7zz303UD0zzsM0MNsDzz3113zVzzsMQ87wTzz33VUDnzzsMQC1yzzz33VyDzzzsMQ9lzzzz33V0DzzzsMQ83zzzzzzzzw"

#HotIf WinActive("ahk_exe Cubase15.exe")   ; adjust EXE if needed
^f::
{   
    ; save mouse position
    MouseGetPos &origX, &origY

    FindInsert(0)

    ; restore original mouse position
    MouseMove origX, origY, 0
}

#HotIf

; Enable for debugging
; F2::Reload

FindInsert(breakFlag){
  global LearnMode

  if (ok:=FindText(&X, &Y, 7, 333, 279, 889, 0, 0, OpenInserts))
  {
    if (LearnMode){

        MouseMove X,Y
        MsgBox("Inserts detected at: " X "," Y)
    }
    
    InsertFX(X+OffsetDetectionArrowXOpen,Y+OffsetDetectionArrowYOpen)
  }
  else if (ok:=FindText(&X, &Y, 7, 333, 279, 889, 0, 0, ClosedInserts))
  {
    if(breakFlag){
        MsgBox "Something went wrong could not open inserts"
        return
    }
    ; Click on Inserts
    MouseMove X,Y
    Click
    ; move mouse away (to prevent hover look) and search again for insert
    MouseMove X+200,Y
    sleep 30
    FindInsert(1)
  }
  else {
    MsgBox("FindText found nothing, Use lib/FindText to generate the Pixelmaps")
  }

}


InsertFX(x,y) {
    global LearnMode 
    color := PixelGetColor(x, y, "RGB")

    if (color = ColorArrow){
        InsertFX(x,y+offsetInsertSlotsY)
    } else {
        if (LearnMode){

            MouseMove X,Y
            MsgBox("Adjust Offsets so that the mouse is now exactly in the gray arrow of the Insert slot (easier to find if plugin is loaded in the first slot)")
        }
        MouseMove x-20,y
        Click
    }
}

