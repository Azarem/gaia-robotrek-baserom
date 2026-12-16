?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_04E8B2 [
  actor < #00, #00, #60, #00, #00, {

  code_04E8B7:
    STZ $09C0
    COP [spawn_render_child] ( @code_04E8EA )
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE9F )
    STX $0EF2
    COP [delay_frames] ( #$0010 )
    COP [show_dialog] ( &string_04E91F )
    COP [delay_frames] ( #$00DC )
    COP [show_dialog] ( &string_04E96C )
    COP [mark_resume]
    LDA $09C0
    BNE loc_04E8DF
    RTL 

  loc_04E8DF:
    COP [request_map] ( #$0035, #01, #00, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]

code_04E8EA {
    LDA #$0800
    TSB $06
    SEP #$20
    PHX 
    LDX #$0018
    LDY #$&chunk_008000.code_008D5C
    JSL $@chunk_008000.code_008277
    PLX 
    LDA #$04
    STA $0888
    LDA #$8F
    STA $0889
    LDY #$0002
    STY $088A
    REP #$20
    COP [mark_resume]
    SEP #$20
    PHX 
    LDX #$0018
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    RTL 
}

string_04E91F `[POS:4,13][BOX:D,3,FF][DLY:6][SFX:0]One day, a rogue band of[N]pirates called Hackers[N]appeared in Rococo.[ESC]`

string_04E96C `[CLR][DLY:6][SFX:0]They spread evil all[N]around Rococo...`