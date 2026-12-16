---------------------------------------------

actor_04CEAC [
  actor < #00, #00, #4C, #00, #00, {

  code_04CEB1:
    COP [load_bitmap] ( $7FD000 )
    COP [branch_if_flag] ( #$032D, &code_04CEC2 )
    COP [adjust_pos_x] ( #$FF60 )
    BRA loc_04CED3
} >
]

code_04CEC2 {
    COP [delay_frames] ( #$0040 )
    COP [set_anim_spd_vx] ( #06, #14, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #B4 )
    COP [wait_anim_frames]

  loc_04CED3:
    COP [set_anim_spd] ( #00, #B4 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #10, #12 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}