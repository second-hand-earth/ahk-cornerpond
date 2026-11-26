#Requires AutoHotkey v2.0

maxBaitCapacity := 25 ; fill in with max bait capacity

; keep track of running state.
isRunning := false

sleep_click := 250

win_title := "ahk_exe Cornerpond.exe"

ColorID := 0x206C56 ; color of the bullseye

; coords of refill bait button center in percent 
refillBaitX := 0.78
refillBaitY := 0.81

F6::
{
    global isRunning, sleep_click
    
    CoordMode "Pixel", "Client"
    CoordMode "Mouse", "Client"

    if isRunning {
        Pause -1
    } else {
        isRunning := true
        ClickOnOrb
        SetTimer ClickOnOrb, sleep_click
    }


}

ClickOnOrb() {
    global win_title, ColorID

    ; The timer can run even after the game loses focus.
    if !WinActive(win_title)
        return

    try {
        WinGetClientPos(, , &width, &height, win_title)
        if PixelSearch(&x, &y, width * 0.38, 0, width * 0.6, height * 0.8, ColorID)
            Click x, y  ; clicks bulls eye pixels
    } catch {
    }
}

RefillBait() {
    global refillBaitX, refillBaitY

}

Esc::ExitApp