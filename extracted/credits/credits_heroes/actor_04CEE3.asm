---------------------------------------------

actor_04CEE3 [
  actor < #00, #00, #48, #00, #00, {

  code_04CEE8:
    COP [adjust_pos_x] ( #$0008 )
    COP [load_spritemap] ( @spritemap_0F8000, #00 )
    COP [face_left]
    COP [branch_if_flag] ( #$032D, &code_04CF00 )
    COP [adjust_pos_x] ( #$00A0 )
    BRA loc_04CF11
} >
]

code_04CF00 {
    COP [delay_frames] ( #$0040 )
    COP [set_anim_spd_vx] ( #00, #0A, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #2C, #2D )
    COP [wait_anim_frames]

  loc_04CF11:
    COP [set_anim_spd] ( #2C, #2D )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #00, #0A, #11 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}