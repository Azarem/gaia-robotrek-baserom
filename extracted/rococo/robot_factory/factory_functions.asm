?BANK 04

?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_0B8000'

!COLDATA                        2132

---------------------------------------------

factory_functions {
    COP [spawn_child] ( #01, #00 )
    COP [child_wait]
    LDA $09C0
    CMP #$000B
    BNE factory_functions
    COP [destroy_self]
    RTL 
}

code_04F2FF {
    COP [spawn_child] ( #06, #00 )
    COP [child_wait]
    LDA $09C0
    CMP #$000B
    BNE code_04F2FF
    COP [destroy_self]
    RTL 
}

code_04F310 {
    COP [set_sprite_priority] ( #30 )
    LDA $09C0
    CMP #$0007
    BEQ loc_04F31C
    RTL 

  loc_04F31C:
    LDA #$2000
    TRB $06

  loc_04F321:
    COP [set_anim] ( #2D )
    COP [wait_anim_done]
    LDA $09C0
    CMP #$000B
    BNE loc_04F321
    COP [destroy_self]
    RTL 
}

code_04F331 {
    LDA $09C0
    CMP #$0007
    BEQ loc_04F33A
    RTL 

  loc_04F33A:
    LDA #$2000
    TRB $06

  loc_04F33F:
    COP [set_anim] ( #2E )
    COP [wait_anim_done]
    LDA $09C0
    CMP #$000B
    BNE loc_04F33F
    COP [destroy_self]
    RTL 
}

code_04F34F {
    LDA #$1000
    TSB $08
    COP [set_anim] ( #22 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0008
    BEQ loc_04F364
    RTL 

  loc_04F364:
    COP [delay_frames] ( #$0020 )
    COP [teleport_xy_facing] ( #0B, #0A, #00 )
    COP [set_anim_spd_vy] ( #22, #09, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #22, #0C, #12 )
    COP [wait_anim_frames]
    INC $09C2
    COP [destroy_self]
    RTL 
}

code_04F381 {
    LDA #$1000
    TSB $08
    COP [set_anim] ( #23 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0008
    BEQ loc_04F396
    RTL 

  loc_04F396:
    COP [delay_frames] ( #$0060 )
    COP [teleport_xy_facing] ( #0B, #0A, #00 )
    COP [set_anim_spd_vy] ( #23, #09, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #23, #0C, #12 )
    COP [wait_anim_frames]
    INC $09C2
    COP [destroy_self]
    RTL 
}

code_04F3B3 {
    LDA #$1000
    TSB $08
    COP [set_anim] ( #24 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0008
    BEQ loc_04F3C8
    RTL 

  loc_04F3C8:
    COP [delay_frames] ( #$00A0 )
    COP [teleport_xy_facing] ( #0B, #0A, #00 )
    COP [set_anim_spd_vy] ( #24, #09, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #24, #0C, #12 )
    COP [wait_anim_frames]
    INC $09C2
    COP [destroy_self]
    RTL 
}

code_04F3E5 {
    COP [mark_resume]
    LDA $09C0
    CMP #$000B
    BEQ loc_04F3F0
    RTL 

  loc_04F3F0:
    COP [delay_frames] ( #$0020 )
    LDA $0A
    AND #$F1FF
    PHA 
    LDA $0672
    ASL 
    XBA 
    ORA $01, S
    STA $0A
    PLA 
    LDA #$2000
    TRB $06
    COP [set_anim_spd_vy] ( #21, #02, #13 )
    COP [wait_anim_frames]
    INC $09C0
    COP [delay_frames] ( #$0078 )
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [set_focus_id] ( #FA )
    COP [spawn_render_child_flags] ( @chunk_0B8000.code_0BA42A, #$A000 )
    PHX 
    TYX 
    LDA $0812
    STA $0000, X
    LDA $0816
    STA $0002, X
    PLX 
    RTL 
}

code_04F43E {
    LDA #$0001
    STA $087E
    LDA $0EEE
    STA $0880
    LDA #$00B3
    STA $0882
    PHX 
    LDX #$0014
    LDY #$&chunk_008000.code_008A57
    JSL $@chunk_008000.code_008277
    PLX 
    SEP #$20
    LDA #$FF
    STA $30
    STA $COLDATA
    REP #$20
    COP [repeat_begin] ( #$0078 )
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [repeat_yield]

  loc_04F47A:
    COP [yield]
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [yield]
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    LDA $30
    CMP #$E0
    BCC loc_04F4A1
    STA $COLDATA
    DEC $30

  loc_04F4A1:
    REP #$20
    LDA $087E
    INC $087E
    INC $087E
    CMP #$003F
    BCC loc_04F47A
    SEP #$20
    LDA #$E0
    STA $COLDATA
    REP #$20
    INC $09C0
    COP [destroy_self]
    RTL 
}