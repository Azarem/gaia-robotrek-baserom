---------------------------------------------

actor_04E426 [
  actor < #01, #00, #48, #00, #00, {

  code_04E42B:
    COP [set_anim_spd_vx] ( #01, #40, #13 )
    COP [wait_anim_frames]
    INC $09C6
    COP [destroy_self]
    RTL 
} >
]