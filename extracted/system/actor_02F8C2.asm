?INCLUDE 'unk36_list_10D000'

---------------------------------------------

actor_02F8C2 [
  actor < #00, #00, #42, #24, #00, {

  code_02F8C7:
    STX $0A0E
    STZ $09C0
    STZ $09C2
    COP [adjust_pos_y] ( #$0001 )
    COP [spawn_render_child] ( @code_02FA31 )

  code_02F8D9:
    COP [player_idle]
    COP [wait_anim_done]
    BRA code_02F8D9

  loc_02F8DF:
    COP [rng_tick]
    LDA $052A
    LSR 
    BCC loc_02F90A
    COP [branch_party_near] ( #$0020, &code_02F902 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02FA51, #$0020, #$FFE0 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_02F8D9
} >
]

code_02F902 {
    COP [set_anim_sprmap] ( #00, #05 )
    COP [wait_anim_clear_sprmap]
    BRA code_02F8D9

  loc_02F90A:
    INC $09C0
    COP [spawn_render_child] ( @code_02FA94 )

  loc_02F912:
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    LDA $09C0
    BNE loc_02F912
    LDA $09C2
    AND #$0003
    BEQ loc_02F92D
    DEC 
    BEQ loc_02F952
    DEC 
    BEQ loc_02F977
    JMP $&code_02F9F7

  loc_02F92D:
    LDA #$14A8
    STA $7F1012, X
    LDA #$0010
    STA $7F1018, X
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02FB03, #$FFC0, #$FF80 )
    COP [set_anim_spd] ( #0A, #08 )
    COP [wait_anim_frames]
    JMP $&code_02F8D9

  loc_02F952:
    LDA #$10A8
    STA $7F1012, X
    LDA #$0010
    STA $7F1018, X
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02FB1B, #$FFC0, #$FF80 )
    COP [set_anim_spd] ( #0A, #08 )
    COP [wait_anim_frames]
    JMP $&code_02F8D9

  loc_02F977:
    LDA #$28A0
    STA $7F1012, X
    LDA #$0018
    STA $7F1018, X
    LDA #$0020
    TSB $06
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [set_anim_vx] ( #00, #04 )
    COP [wait_anim_done]
    COP [spawn_render_child_offset] ( @code_02FB59, #$0048, #$FFE0 )
    COP [spawn_render_child_offset] ( @code_02FB59, #$0048, #$0000 )
    COP [spawn_render_child_offset] ( @code_02FB59, #$0048, #$0020 )
    COP [set_anim_spd] ( #0A, #02 )
    COP [wait_anim_frames]
    COP [repeat_begin] ( #$0008 )
    COP [spawn_render_child_offset] ( @code_02FB87, #$0058, #$FFE0 )
    COP [delay_frames] ( #$0004 )
    COP [spawn_render_child_offset] ( @code_02FB87, #$0058, #$0000 )
    COP [delay_frames] ( #$0004 )
    COP [spawn_render_child_offset] ( @code_02FB87, #$0058, #$0020 )
    COP [delay_frames] ( #$0004 )
    COP [repeat_yield]
    COP [set_anim_spd] ( #0A, #02 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #00, #03 )
    COP [wait_anim_done]
    LDA #$0020
    TRB $06
    JMP $&code_02F8D9
}

code_02F9F7 {
    LDA #$00C8
    STA $7F1012, X
    LDA #$0010
    STA $7F1018, X
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [spawn_render_child_counter] ( @code_02FB33, #$0004 )
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    COP [spawn_render_child_counter] ( @code_02FB33, #$0002 )
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    COP [spawn_render_child_counter] ( @code_02FB33, #$0000 )
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    JMP $&code_02F8D9
}

code_02FA31 {
    LDA #$&unk36_list_10D000
    STA $7F2002, X
    LDA #$&loc_02FA4E
    STA $7F2006, X
    LDA #$*loc_02FA4E
    STA $7F2008, X

  loc_02FA46:
    COP [spawn_child] ( #0E, #01 )
    COP [child_wait]
    BRA loc_02FA46

  loc_02FA4E:
    COP [destroy_self]
    RTL 
}

code_02FA51 {
    COP [init_party_render] ( #$0030, #$2000, #01 )
    COP [queue_sfx_3] ( #1A )
    LDY $0A02
    BNE loc_02FA6D
    LDY $0A04
    BNE loc_02FA6D
    LDY $0A06
    BNE loc_02FA6D
    COP [destroy_self]
    RTL 

  loc_02FA6D:
    LDA $0000, Y
    STA $34
    LDA $0002, Y
    STA $36
    COP [setup_smooth_move] ( #08, #$FF08 )
    COP [exec_smooth_move]
    LDA #$0010
    TRB $06
    COP [queue_sfx_3] ( #13 )
    COP [load_portrait] ( #06 )
    COP [set_sprmap_render] ( #01, @spritemap_13E000 )
    COP [sprmap_render_wait]
    COP [destroy_self]
    RTL 
}

code_02FA94 {
    COP [repeat_begin] ( #$0020 )
    JSR $&code_02FC05
    COP [delay_frames] ( #$0002 )
    COP [repeat_yield]
    COP [delay_frames] ( #$0010 )
    COP [repeat_begin] ( #$0010 )
    JSR $&code_02FAE3
    COP [delay_frames] ( #$0004 )
    COP [repeat_yield]

  loc_02FAB2:
    COP [rng_tick]
    LDA $052A
    AND #$0007
    BEQ loc_02FAC5
    JSR $&code_02FAE3
    COP [delay_frames] ( #$0004 )
    BRA loc_02FAB2

  loc_02FAC5:
    LDA $09C2
    LSR 
    LSR 
    STA $09C2
    JSR $&code_02FBB6
    COP [repeat_begin] ( #$0020 )
    JSR $&code_02FC7F
    COP [delay_frames] ( #$0002 )
    COP [repeat_yield]
    STZ $09C0
    COP [destroy_self]
    RTL 
}

code_02FAE3 {
    SEP #$20
    LDA $09C2
    CLC 
    ADC #$04
    AND #$0C
    STA $09C2
    LDA $0596
    STA $05A0
    LDA #$20
    ORA #$03
    ORA $09C2
    STA $05A3
    REP #$20
    RTS 
}

code_02FB03 {
    COP [init_party_render] ( #$0020, #$0058, #02 )
    COP [queue_sfx_3] ( #27 )
    COP [load_portrait] ( #0C )
    COP [set_sprmap_render] ( #01, @spritemap_14C000 )
    COP [sprmap_render_wait]
    COP [destroy_self]
    RTL 
}

code_02FB1B {
    COP [init_party_render] ( #$0020, #$0058, #02 )
    COP [queue_sfx_3] ( #2B )
    COP [load_portrait] ( #0C )
    COP [set_sprmap_render] ( #02, @spritemap_14C000 )
    COP [sprmap_render_wait]
    COP [destroy_self]
    RTL 
}

code_02FB33 {
    COP [init_party_render] ( #$0020, #$2050, #02 )
    COP [queue_sfx_3] ( #0B )
    COP [face_toward]
    COP [calc_target_pos] ( #03, #$0000 )
    COP [adjust_pos_y] ( #$FFC0 )
    COP [load_portrait] ( #0C )
    COP [set_sprmap_render] ( #00, @spritemap_14C000 )
    COP [sprmap_render_wait]
    COP [queue_sfx_3] ( #13 )
    COP [destroy_self]
    RTL 
}

code_02FB59 {
    LDA #$0230
    STA $06
    LDA #$0000
    STA $08
    COP [queue_sfx_3] ( #05 )
    COP [load_portrait] ( #0C )
    COP [set_sprmap_render_spd] ( #10, #03, #$C000, #94 )
    COP [sprmap_render_wait_multi]
    COP [set_sprmap_render_spd] ( #04, #04, #$C000, #94 )
    COP [sprmap_render_wait_multi]
    COP [set_sprmap_render_spd] ( #10, #03, #$C000, #94 )
    COP [sprmap_render_wait_multi]
    COP [destroy_self]
    RTL 
}

code_02FB87 {
    COP [init_party_render] ( #$0020, #$2010, #02 )
    COP [queue_sfx_3] ( #13 )
    COP [load_portrait] ( #0C )
    COP [set_sprmap_render_spd] ( #20, #05, #$C000, #94 )
    COP [sprmap_render_wait_multi]
    COP [destroy_self]
    RTL 
}

code_02FBA0 {
    BRK #$00
    WDM 
    BIT $00
    STX $0A0E

  loc_02FBA8:
    COP [player_idle]
    COP [wait_anim_done]
    BRA loc_02FBA8

  loc_02FBAE:
    COP [set_anim_spd] ( #03, #02 )
    COP [wait_anim_frames]
    BRA loc_02FBA8
}

code_02FBB6 {
    PHB 
    PHX 
    CMP #$0000
    BNE loc_02FBCB
    LDX #$&palette_1713EE
    LDY #$0640
    LDA #$007F
    MVN #$7F, #$^palette_1713EE
    BRA loc_02FC02

  loc_02FBCB:
    CMP #$0001
    BNE loc_02FBDE
    LDX #$&palette_17146E
    LDY #$0640
    LDA #$007F
    MVN #$7F, #$^palette_17146E
    BRA loc_02FC02

  loc_02FBDE:
    CMP #$0002
    BNE loc_02FBF1
    LDX #$&palette_1714EE
    LDY #$0640
    LDA #$007F
    MVN #$7F, #$^palette_1714EE
    BRA loc_02FC02

  loc_02FBF1:
    CMP #$0003
    BNE loc_02FC02
    LDX #$&palette_17156E
    LDY #$0640
    LDA #$007F
    MVN #$7F, #$^palette_17156E

  loc_02FC02:
    PLX 
    PLB 
    RTS 
}

code_02FC05 {
    PHP 
    PHD 
    PHX 
    REP #$20
    LDA #$0000
    TCD 
    LDX #$0040

  loc_02FC11:
    LDA $7E3800, X
    AND #$03E0
    LSR 
    LSR 
    LSR 
    LSR 
    LSR 
    STA $00
    LDA $7E3800, X
    AND #$03E0
    ASL 
    ASL 
    ASL 
    ASL 
    ASL 
    STA $02
    LDA $7E3800, X
    AND #$001F
    CMP $00
    BEQ loc_02FC42
    BCC loc_02FC3F
    DEC 
    STA $00
    BRA loc_02FC42

  loc_02FC3F:
    INC 
    STA $00

  loc_02FC42:
    LDA $7E3800, X
    AND #$7C00
    CMP $02
    BEQ loc_02FC5D
    BCC loc_02FC57
    SEC 
    SBC #$0400
    STA $02
    BRA loc_02FC5D

  loc_02FC57:
    CLC 
    ADC #$0400
    STA $02

  loc_02FC5D:
    LDA $7E3800, X
    AND #$03E0
    ORA $02
    ORA $00
    STA $7E3800, X
    INX 
    INX 
    CPX #$00C0
    BCC loc_02FC11
    LDA $7E3840
    STA $7E3800
    PLX 
    PLD 
    PLP 
    RTS 
}

code_02FC7F {
    PHP 
    REP #$20
    LDX #$0040

  loc_02FC85:
    LDA $7F0600, X
    AND #$001F
    STA $00
    LDA $7F0600, X
    AND #$03E0
    STA $02
    LDA $7F0600, X
    AND #$7C00
    STA $04
    LDA $7E3800, X
    AND #$001F
    CMP $00
    BEQ loc_02FCB1
    BCS loc_02FCB0
    INC 
    BRA loc_02FCB1

  loc_02FCB0:
    DEC 

  loc_02FCB1:
    STA $00
    LDA $7E3800, X
    AND #$03E0
    CMP $02
    BEQ loc_02FCCA
    BCS loc_02FCC6
    CLC 
    ADC #$0020
    BRA loc_02FCCA

  loc_02FCC6:
    SEC 
    SBC #$0020

  loc_02FCCA:
    STA $02
    LDA $7E3800, X
    AND #$7C00
    CMP $04
    BEQ loc_02FCE3
    BCS loc_02FCDF
    CLC 
    ADC #$0400
    BRA loc_02FCE3

  loc_02FCDF:
    SEC 
    SBC #$0400

  loc_02FCE3:
    ORA $02
    ORA $00
    STA $7E3800, X
    INX 
    INX 
    CPX #$00C0
    BCC loc_02FC85
    LDA $7E3840
    STA $7E3800
    PLP 
    RTS 
}