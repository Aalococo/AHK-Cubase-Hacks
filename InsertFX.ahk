;  Author  : aaloco
;  Version : 1.0
;  Date    : 2025-08-26

#Include libs/findText.ahk

CoordMode "Mouse"
CoordMode "Pixel"

; Fixed Offsets (might need to be changed on different resolutions)
offsetInsertSlotsY := 30
OffsetDetectionArrowXOpen := 156
OffsetDetectionArrowYOpen := 35


; color definitions
ColorArrow := 0xC8C8C8 

; FindText References
ClosedInserts:="<>*159$63.zzzzzzzzzzzzzz7zzzzzzzzzszzzzzzzzzz7zzzzzybzzszzzzzzoDzz68S3UsYUTzsk10M30Y0zz668uC8SUDzsll1k17o7zz6CA208yXzzsllsFz7pzzz6C/U7Myzzzsll0M37rzzz6C87UMzzzzzzzzzzzw"
OpenInserts:="|<>*158$65.zzzzzzzzzzzzzzszzzzzzzzzzlzzzzzzq0TzXzzzzzzA0zz7zzzzzyQ1zyAEw71l8s7zwM0UA1UFsDzskl7Fl3nkzzlXW3U2DblzzX76104TDbzz6CD2DsyTjzyAQL0ClwzzzwMsUA1Xtzzzsll0w37vzzzzzzzzzzw"

#HotIf WinActive("ahk_exe Cubase14.exe")   ; adjust EXE if needed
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

  if (ok:=FindText(&X, &Y, 70-150000, 503-150000, 70+150000, 503+150000, 0, 0, OpenInserts))
  {
    InsertFX(X+OffsetDetectionArrowXOpen,Y+OffsetDetectionArrowYOpen)
  }
  else if (ok:=FindText(&X, &Y, 70-150000, 503-150000, 70+150000, 503+150000, 0, 0, ClosedInserts))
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
    ;MsgBox "found nothing"
  }

}


InsertFX(x,y) {
    
    color := PixelGetColor(x, y, "RGB")
    ; MsgBox "InsertFX at (" x "," y "): got " Format("0x{:06X}", color)

    if (color = ColorArrow){
        ;MsgBox "Occupied Slot"
        InsertFX(x,y+offsetInsertSlotsY)
    } else {
        ;MsgBox "Free Slot"
        MouseMove x-20,y
        Click
    }
}