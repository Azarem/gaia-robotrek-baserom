---------------------------------------------

actor_04BCB7 [
  actor < #00, #00, #48, #20, #00, {

  code_04BCBC:
    COP [gate_flag] ( #$0326 )
    COP [solid_off]
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [branch_if_flag] ( #$8328, &code_04BD06 )
    COP [adjust_pos_x] ( #$FFFD )

  loc_04BCD2:
    COP [set_anim] ( #14 )
    COP [wait_anim_done]
    COP [branch_if_map] ( #$0078, &code_04BCE7 )
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #25, #16, #02, &code_04BCF1 )
    RTL 
} >
]

code_04BCE7 {
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #02, #07, #02, &code_04BCF1 )
    RTL 
}

code_04BCF1 {
    COP [set_flag] ( #$8321 )
    COP [set_flag] ( #$8328 )
    STX $0EEE
    COP [set_anim_spd_vy] ( #16, #09, #11 )
    COP [wait_anim_frames]
    COP [mark_resume]
    RTL 
}

code_04BD06 {
    COP [adjust_pos_xy] ( #$FFFD, #$0080 )
    COP [set_anim_spd_vy] ( #17, #08, #12 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$0321 )
    COP [set_flag] ( #$0328 )
    BRA loc_04BCD2
}