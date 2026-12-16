?INCLUDE 'chunk_048000'
?INCLUDE 'chunk_0A8000'

!TM                             212C
!STAT78                         213F

---------------------------------------------

actor_04B187 [
  actor < #00, #00, #40, #00, #00, {

  code_04B18C:
    COP [adjust_pos_x] ( #$FFF8 )
    STZ $09C0
    SEP #$20
    LDA $STAT78
    BIT #$10
    REP #$20
    BNE loc_04B1C8
    COP [spawn_render_child] ( @code_04B25F )
    COP [spawn_render_child] ( @code_04B280 )
    COP [mark_resume]
    LDA $09C0
    BNE loc_04B1B0
    RTL 

  loc_04B1B0:
    COP [set_anim_spd] ( #00, #02 )
    COP [wait_anim_frames]
    LDA $0674
    JSL $@chunk_0A8000.code_0AFC5D
    COP [request_map] ( #$0004, #01, #01, #00, #00 )
    COP [mark_resume]
    RTL 

  loc_04B1C8:
    PHB 
    SEP #$20
    LDA #$04
    STA $TM
    LDA #$^consolestring_04B1E7
    PHA 
    PLB 
    REP #$20
    LDY #$&consolestring_04B1E7
    JSL $@chunk_048000.code_049F2D
    PLB 
    LDA #$0001
    TSB $0EE2
    COP [mark_resume]
    RTL 
} >
]

consolestring_04B1E7 ~[POS:204]           WARNING![N]This game pak is not designed[N]for your SUPER FAMICOM or[N]Super NES.[N]             ENIX CORPORATION~

code_04B25F {
    LDA $0006, X
    ORA #$0800
    STA $0006, X
    COP [spawn_child] ( #3C, #00 )
    COP [child_wait]
    COP [spawn_child] ( #3D, #00 )
    COP [child_wait]
    COP [spawn_child] ( #3E, #00 )
    COP [child_wait]
    INC $09C0
    COP [destroy_self]
    RTL 
}

code_04B280 {
    LDA $0006, X
    ORA #$0800
    STA $0006, X
    COP [spawn_child] ( #3F, #00 )
    COP [child_wait]
    COP [spawn_child] ( #40, #00 )
    COP [child_wait]
    COP [spawn_child] ( #41, #00 )
    COP [child_wait]
    COP [destroy_self]
    RTL 
}