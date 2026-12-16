---------------------------------------------

actor_04CF21 [
  actor < #0C, #00, #48, #00, #00, {

  code_04CF26:
    COP [face_left]
    COP [branch_if_flag] ( #$032D, &code_04CF34 )
    COP [adjust_pos_x] ( #$00A0 )
    BRA loc_04CF45
} >
]

code_04CF34 {
    COP [delay_frames] ( #$0040 )
    COP [set_anim_spd_vx] ( #0C, #0A, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #0B, #B4 )
    COP [wait_anim_frames]

  loc_04CF45:
    COP [set_anim_spd] ( #0B, #B4 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0C, #0C, #11 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}