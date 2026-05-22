; CdM-8 display test / starter for a 16x16 MMIO protocol
; Port map used in the proto pack:
;   0xF0 row index
;   0xF1 row low  (bits 7..0)
;   0xF2 row high (bits 15..8)
;   0xF3 control  (write 1 to commit)
;
; This is a practical starter, not the full Game of Life yet.

asect 0xF0
DISP_ROW: ds 1
DISP_LO:  ds 1
DISP_HI:  ds 1
DISP_CTL: ds 1

asect 0x00
start:
    ; clear / paint simple test pattern
    ldi r0, 0          ; row 0
    jsr draw_diag
    ldi r0, 1
    jsr draw_diag
    ldi r0, 2
    jsr draw_diag
    ldi r0, 3
    jsr draw_diag
    ldi r0, 4
    jsr draw_diag
    ldi r0, 5
    jsr draw_diag
    ldi r0, 6
    jsr draw_diag
    ldi r0, 7
    jsr draw_diag
    ldi r0, 8
    jsr draw_diag
    ldi r0, 9
    jsr draw_diag
    ldi r0, 10
    jsr draw_diag
    ldi r0, 11
    jsr draw_diag
    ldi r0, 12
    jsr draw_diag
    ldi r0, 13
    jsr draw_diag
    ldi r0, 14
    jsr draw_diag
    ldi r0, 15
    jsr draw_diag

forever:
    br forever

; input: r0 = row number 0..15
; writes one bit roughly on the diagonal
draw_diag:
    ; store row index
    ldi r1, DISP_ROW
    st  r1, r0

    ; choose low/high mask
    ; rows 0..7 -> low byte
    ; rows 8..15 -> high byte
    ldi r2, 0
    ldi r3, 0
    cmp r0, r2
    if
    is eq
        ldi r2, 0b00000001
    fi

    ldi r1, 1
    cmp r0, r1
    if
    is eq
        ldi r2, 0b00000010
    fi

    ldi r1, 2
    cmp r0, r1
    if
    is eq
        ldi r2, 0b00000100
    fi

    ldi r1, 3
    cmp r0, r1
    if
    is eq
        ldi r2, 0b00001000
    fi

    ldi r1, 4
    cmp r0, r1
    if
    is eq
        ldi r2, 0b00010000
    fi

    ldi r1, 5
    cmp r0, r1
    if
    is eq
        ldi r2, 0b00100000
    fi

    ldi r1, 6
    cmp r0, r1
    if
    is eq
        ldi r2, 0b01000000
    fi

    ldi r1, 7
    cmp r0, r1
    if
    is eq
        ldi r2, 0b10000000
    fi

    ldi r1, 8
    cmp r0, r1
    if
    is eq
        ldi r3, 0b00000001
    fi

    ldi r1, 9
    cmp r0, r1
    if
    is eq
        ldi r3, 0b00000010
    fi

    ldi r1, 10
    cmp r0, r1
    if
    is eq
        ldi r3, 0b00000100
    fi

    ldi r1, 11
    cmp r0, r1
    if
    is eq
        ldi r3, 0b00001000
    fi

    ldi r1, 12
    cmp r0, r1
    if
    is eq
        ldi r3, 0b00010000
    fi

    ldi r1, 13
    cmp r0, r1
    if
    is eq
        ldi r3, 0b00100000
    fi

    ldi r1, 14
    cmp r0, r1
    if
    is eq
        ldi r3, 0b01000000
    fi

    ldi r1, 15
    cmp r0, r1
    if
    is eq
        ldi r3, 0b10000000
    fi

    ldi r1, DISP_LO
    st  r1, r2
    ldi r1, DISP_HI
    st  r1, r3

    ldi r1, DISP_CTL
    ldi r2, 1
    st  r1, r2
    rts

end
