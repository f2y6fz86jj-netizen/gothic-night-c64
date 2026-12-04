; Gothic Night C64 - titolo e schermata iniziale

!cpu 6510

*=$0801

!byte $0c,$08,$0a,$00,$9e,$20,$32,$30,$36,$34,$00,$00,$00

*=$0810

start:
    jsr $e544           ; C64 KERNAL: clear screen

    lda #$01
    sta $d020           ; bordo nero
    sta $d021           ; sfondo nero

    lda #$05
    sta $0286           ; colore verde

    ldx #$00
print_title:
    lda title_text,x
    beq wait_key
    jsr $ffd2
    inx
    bne print_title

wait_key:
    jsr $ffe4
    beq wait_key

reset_game:
    lda #$00
    sta $d020
    sta $d021
    rts

title_text:
    !text "GOTHIC NIGHT",13
    !text "ACTION ARCADE",13,13
    !text "PREMI UN TASTO",0
