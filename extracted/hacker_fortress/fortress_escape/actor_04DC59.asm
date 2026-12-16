?INCLUDE 'chunk_008000'

!WOBJSEL                        2125

---------------------------------------------

actor_04DC59 [
  actor < #00, #00, #68, #00, #00, {

  code_04DC5E:
    STZ $09C0
    COP [adjust_pos_x] ( #$0008 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_04DDB5 )
    INC $09C0
    COP [delay_frames] ( #$0078 )
    LDA #$0001
    STA $087E
    STX $0880
    LDA #$0033
    STA $0882
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    LDY #$&chunk_008000.code_008A57
    JSL $@chunk_008000.code_008277
    PLX 
    REP #$20
    COP [yield]
    SEP #$20
    LDA #$30
    STA $WOBJSEL
    LDA #$30
    STA $7F0C2E
    LDA #$4A
    STA $7F0C2F
    LDA #$82
    STA $7F0C30
    REP #$20
    COP [repeat_begin] ( #$0020 )
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    INC $087E
    REP #$20
    COP [yield]
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [repeat_yield]
    COP [spawn_render_child] ( @code_04DDAC )
    COP [repeat_begin] ( #$0014 )
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    INC $087E
    LDA $7F0C2E
    INC 
    AND #$1F
    BEQ loc_04DCFF
    ORA #$20
    STA $7F0C2E

  loc_04DCFF:
    LDA $7F0C2F
    INC 
    AND #$1F
    BEQ loc_04DD0E
    ORA #$40
    STA $7F0C2F

  loc_04DD0E:
    LDA $7F0C30
    INC 
    AND #$1F
    BEQ loc_04DD1D
    ORA #$80
    STA $7F0C30

  loc_04DD1D:
    REP #$20
    COP [yield]
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [repeat_yield]
    COP [request_map] ( #$0175, #09, #01, #00, #00 )
    COP [repeat_begin] ( #$000A )
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    INC $087E
    LDA $7F0C2E
    INC 
    AND #$1F
    BEQ loc_04DD59
    ORA #$20
    STA $7F0C2E

  loc_04DD59:
    LDA $7F0C2F
    INC 
    AND #$1F
    BEQ loc_04DD68
    ORA #$40
    STA $7F0C2F

  loc_04DD68:
    LDA $7F0C30
    INC 
    AND #$1F
    BEQ loc_04DD77
    ORA #$80
    STA $7F0C30

  loc_04DD77:
    REP #$20
    COP [yield]
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [repeat_yield]
    SEP #$20
    LDA #$00
    STA $7F0C2E
    STA $7F0C2F
    STA $7F0C30
    REP #$20
    COP [mark_resume]
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    RTL 
} >
]

code_04DDAC {
    COP [spawn_child] ( #4C, #00 )
    COP [child_wait]
    COP [destroy_self]
    RTL 
}

string_04DDB5 `[POS:5,13][BOX:C,4,FF][DLY:5][SFX:0][TPL:3]Was it a waste?[N]The Tetron......[PAU:78][CLR][TPL:1]It's best to[N]leave it alone.[PAU:3C][CLR]It's been laid to rest.[PAU:78][CLR]He fell into a[N][PAU:3C]deep [PAU:1E]deep [PAU:1E]sleep.[PAU:B4][DES]`