; CdM-8 macro-assembly stub for the chosen 16x16 display MMIO protocol
; Protocol chosen for the Logisim proto pack:
;   0xF0 = row index  (0..15)
;   0xF1 = row low    (bits 7..0)
;   0xF2 = row high   (bits 15..8)
;   0xF3 = control    (bit0=commit, bit1=clear planned)

asect 0xF0
DISP_ROW:  ds 1
DISP_LO:   ds 1
DISP_HI:   ds 1
DISP_CTL:  ds 1

asect 0x20
tmp_row:   ds 1
tmp_lo:    ds 1
tmp_hi:    ds 1

asect 0x00
start:
    ; example:
    ; draw a single pixel in row 0, bit 0
    ldi r0, 0
    ldi r1, DISP_ROW
    st  r1, r0

    ldi r0, 0b00000001
    ldi r1, DISP_LO
    st  r1, r0

    ldi r0, 0b00000000
    ldi r1, DISP_HI
    st  r1, r0

    ldi r0, 0b00000001
    ldi r1, DISP_CTL
    st  r1, r0

forever:
    br forever

end

; Recommended helper idea for your real Game of Life:
;
; write_row(row, low, high):
;   ST row  -> DISP_ROW
;   ST low  -> DISP_LO
;   ST high -> DISP_HI
;   ST 1    -> DISP_CTL
;   RTS
;
; Then render_field loops row=0..15 and writes each 16-bit row image.
