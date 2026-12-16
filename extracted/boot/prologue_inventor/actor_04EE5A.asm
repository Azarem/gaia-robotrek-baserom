---------------------------------------------

actor_04EE5A [
  actor < #00, #00, #48, #00, #00, {

  code_04EE5F:
    COP [delay_frames] ( #$0070 )
    BRA loc_04EE6E
} >
]

actor_04EE65 [
  actor < #00, #00, #48, #00, #00, {

  code_04EE6A:
    COP [delay_frames] ( #$0080 )

  loc_04EE6E:
    COP [set_anim_spd_vx] ( #1A, #11, #02 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
} >
]