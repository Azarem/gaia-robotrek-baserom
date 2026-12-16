---------------------------------------------

actor_04EE78 [
  actor < #00, #00, #48, #00, #00, {

  code_04EE7D:
    COP [delay_frames] ( #$00A0 )
    COP [set_anim_spd_vx] ( #0A, #11, #02 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
} >
]