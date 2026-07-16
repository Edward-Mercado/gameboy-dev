; =========================================================================
; GROUP 1: SETTING UP THE MEMORY
; =========================================================================
SECTION "MySpriteSection", ROM0 ; Tell the Game Boy where to store this data

; =========================================================================
; GROUP 2: THE SMILEY FACE SPRITE TILE
; =========================================================================
MySmileSprite:                  ; A label (bookmark) so we can find this sprite
    dw `00333300                ; Row 1: The top of the head
    dw `03000030                ; Row 2: The upper sides of the head
    dw `30300303                ; Row 3: Left eye, right eye, and outer borders
    dw `30000003                ; Row 4: Empty space (cheeks)
    dw `30300303                ; Row 5: Corners of the mouth (smile starts)
    dw `30033003                ; Row 6: The bottom curve of the smile
    dw `03000030                ; Row 7: The chin curving inward
    dw `00333300                ; Row 8: The very bottom of the chin