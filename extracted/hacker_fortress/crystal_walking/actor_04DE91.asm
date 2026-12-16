---------------------------------------------

actor_04DE91 [
  actor < #00, #00, #4C, #00, #00, {

  code_04DE96:
    COP [adjust_pos_x] ( #$0008 )
    COP [load_bitmap] ( $7FD000 )
    COP [set_anim_spd] ( #06, #20 )
    COP [wait_anim_frames]
    COP [request_map] ( #$0173, #05, #01, #00, #00 )
    COP [set_anim_spd] ( #06, #04 )
    COP [wait_anim_frames]
    RTL 
} >
]