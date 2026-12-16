?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_048000'
?INCLUDE 'chunk_08D15C'
?INCLUDE 'chunk_0A8000'
?INCLUDE 'chunk_0B8000'

!APUIO0                         2140

---------------------------------------------

actor_04B29E [
  actor < #00, #00, #60, #00, #00, {

  code_04B2A3:
    JSL $@chunk_08D15C.code_08E97E
    LDA #$0080
    STA $0594
    STZ $080A
    STZ $0812
    LDA #$0003
    STA $080E
    STA $0816
    LDA #$FFFB
    STA $0858
    COP [delay_frames] ( #$0002 )
    LDA #$0080
    TSB $0B72
    PHX 
    LDX #$0006
    LDY #$&chunk_008000.code_0085AB
    JSL $@chunk_008000.code_008277
    PLX 
    JSL $@chunk_08D15C.code_08F205
    COP [set_focus_id] ( #FA )
    COP [spawn_render_child_flags] ( @chunk_0B8000.code_0B836B, #$A000 )
    PHX 
    TYX 
    LDA $0812
    STA $0000, X
    LDA $0816
    STA $0002, X
    PLX 
    COP [destroy_self]
    RTL 
} >
]

code_04B2F8 {
    LDA #$0080
    TRB $0B72
    STZ $0856
    STZ $0858
    COP [branch_if_flag] ( #$8320, &code_04B37C )
    COP [set_flag] ( #$8320 )
    COP [delay_frames] ( #$0002 )
    SEP #$20
    LDA $0596
    AND #$FE
    STA $05A0
    LDA #$00
    STA $05A2
    REP #$20
    LDA #$0000
    STA $7E3800
    LDA #$2CE7
    STA $7E3804
    LDA #$4E73
    STA $7E380E
    STA $7E3816
    STA $7E381E
    STZ $080A
    STZ $0812
    STZ $080E
    STZ $0816
    STZ $00
    STZ $02
    COP [spawn_render_child_offset_flags] ( @code_04B3BD, #$0024, #$0066, #$8000 )
    STZ $0672
    COP [open_status_menu]
    LDA #$FFF0
    STA $056E
    JSL $@chunk_048000.code_04C874
    JSL $@chunk_08D15C.code_08EEBD
    JSL $@chunk_0A8000.code_0AF2E4
    LDA #$0002
    STA $05AC
    COP [delay_frames] ( #$0002 )
}

code_04B37C {
    JSL $@chunk_08D15C.code_08E97E
    LDA $06F0
    STA $0A12
    LDA $06F2
    STA $0A14
    LDA $06F4
    STA $0A16
    SEP #$20
    LDA $0674
    STA $APUIO0
    REP #$20
    LDA $0600
    STA $05A6
    LDA $0602
    STA $05B6
    LDA $0604
    STA $05BA
    LDA $0606
    STA $05BE
    STZ $0541
    STZ $0594
    COP [mark_resume]
    RTL 
}

code_04B3BD {
    COP [load_spritemap] ( @spritemap_0E8000, #00 )
    COP [load_bitmap] ( $7FD000 )
    COP [set_sprite_palette] ( #0E )

  loc_04B3CB:
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    LDA $0672
    BEQ loc_04B3CB
    COP [destroy_self]
    RTL 
}