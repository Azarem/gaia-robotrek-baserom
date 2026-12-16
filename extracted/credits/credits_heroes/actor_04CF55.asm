---------------------------------------------

actor_04CF55 [
  actor < #15, #00, #48, #00, #00, {

  code_04CF5A:
    COP [face_left]
    COP [branch_if_flag] ( #$032D, &code_04CF68 )
    COP [adjust_pos_x] ( #$00A0 )
    BRA loc_04CF79
} >
]

code_04CF68 {
    COP [delay_frames] ( #$0040 )
    COP [set_anim_spd_vx] ( #15, #0A, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #14, #B4 )
    COP [wait_anim_frames]

  loc_04CF79:
    COP [set_anim_spd] ( #14, #B4 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #15, #0E, #11 )
    COP [wait_anim_frames]
    INC $09C6
    COP [destroy_self]
    RTL 
}