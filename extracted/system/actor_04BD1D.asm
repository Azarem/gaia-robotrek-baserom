!CGADSUB                        2131

---------------------------------------------

actor_04BD1D [
  actor < #00, #00, #48, #20, #00, {

  code_04BD22:
    COP [gate_flag] ( #$0327 )
    COP [solid_off]
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [branch_if_flag] ( #$8329, &code_04BD6C )
    COP [adjust_pos_x] ( #$0003 )

  loc_04BD38:
    COP [set_anim] ( #14 )
    COP [wait_anim_done]
    COP [branch_if_map] ( #$00E7, &code_04BD4D )
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #29, #16, #03, &code_04BD57 )
    RTL 
} >
]

code_04BD4D {
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #0D, #05, #03, &code_04BD57 )
    RTL 
}

code_04BD57 {
    COP [set_flag] ( #$8321 )
    COP [set_flag] ( #$8329 )
    STX $0EEE
    COP [set_anim_spd_vy] ( #16, #09, #11 )
    COP [wait_anim_frames]
    COP [mark_resume]
    RTL 
}

code_04BD6C {
    COP [adjust_pos_xy] ( #$0003, #$0080 )
    COP [set_anim_spd_vy] ( #17, #08, #12 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$0321 )
    COP [set_flag] ( #$0329 )
    BRA loc_04BD38

  code_04BD83:
    LDA #$2800
    STA $06
    LDA #$0000
    STA $08
    LDA $05AE
    BEQ loc_04BD93
    RTL 

  loc_04BD93:
    COP [mark_resume]
    COP [branch_if_flag] ( #$832E, &code_04BD9C )
    RTL 
}

code_04BD9C {
    SEP #$20
    LDA $0596
    STA $05A0
    LDA $0597
    ORA #$02
    STA $0597
    STA $05A1
    REP #$20

  code_04BDB1:
    COP [spawn_child] ( #0D, #00 )
    COP [child_wait]
    COP [branch_if_flag] ( #$832E, &code_04BDB1 )
    COP [branch_if_map] ( #$817A, &code_04BDB1 )
    COP [set_flag] ( #$833B )
    SEP #$20
    STZ $CGADSUB
    STZ $05A2
    REP #$20
    COP [mark_resume]
    RTL 
}