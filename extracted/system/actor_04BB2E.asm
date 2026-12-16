?INCLUDE 'chunk_008000'

!WOBJSEL                        2125
!WH2                            2128
!WH3                            2129
!COLDATA                        2132

---------------------------------------------

actor_04BB2E [
  actor < #00, #00, #68, #00, #00, {

  code_04BB33:
    COP [spawn_actor_head] ( @code_04BB57, #$2800 )

  loc_04BB3A:
    COP [mark_resume]
    LDA #$0008
    STA $087E
    COP [branch_if_focus_id] ( #51, &code_04BB48 )

  code_04BB47:
    RTL 
} >
]

code_04BB48 {
    COP [mark_resume]
    LDA #$001E
    STA $087E
    COP [branch_if_focus_id] ( #51, &code_04BB47 )
    BRA loc_04BB3A
}

code_04BB57 {
    SEP #$20
    LDA #$ED
    STA $COLDATA
    LDA #$B3
    STA $0882
    REP #$20
    LDA #$0008
    STA $087E
    LDA $0EEE
    STA $0880
    PHX 
    LDX #$0014
    LDY #$&chunk_008000.code_008A57
    JSL $@chunk_008000.code_008277
    PLX 
    COP [mark_resume]
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    RTL 
}

code_04BB8D {
    LDA #$2800
    STA $06
    LDA #$0000
    STA $08
    LDA $22
    STA $0884
    LDA $7F0022, X
    STA $0886
    PHX 
    LDX #$0016
    LDY #$&chunk_008000.code_00900F
    JSL $@chunk_008000.code_008277
    PLX 
    COP [mark_resume]
    COP [branch_if_flag] ( #$0323, &code_04BBC5 )
    SEP #$20
    PHX 
    LDX #$0016
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    RTL 
}

code_04BBC5 {
    SEP #$20
    LDA #$20
    STA $WOBJSEL
    LDA #$00
    STA $WH2
    STA $WH3
    REP #$20
    COP [destroy_self]
    RTL 
}

code_04BBD9 {
    LDA #$2800
    STA $06
    LDA #$0400
    STA $08
    COP [solid_off]

  code_04BBE5:
    COP [snap_to_player_if_flag] ( #$0324, &code_04BBF2 )
    COP [yield_to_delay] ( @code_04BBE5, #$0004 )
}

code_04BBF2 {
    LDA #$0800
    STA $06
    LDA #$0400
    STA $08
    COP [load_spritemap] ( @spritemap_12D000, #01 )
    LDA $0E22
    STA $0A
    COP [solid_off]
    COP [claim_follower_slot]

  loc_04BC0B:
    COP [mark_resume]
    COP [follower_step] ( #0C, #$0325 )
    COP [wait_anim_frames]
    BRA loc_04BC0B

  loc_04BC16:
    BRK #$00
    NOP 
    NOP 
    COP [solid_on]
    COP [branch_if_flag] ( #$0324, &code_04BBD9 )
    LDA #$0800
    STA $06
    LDA #$0000
    STA $08
    COP [release_id] ( #50 )
    COP [set_move_profile] ( #01 )

  loc_04BC32:
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA loc_04BC32
}