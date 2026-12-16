---------------------------------------------

actor_0CC77F [
  actor < #00, #00, #49, #00, #00, {

  code_0CC784:
    COP [gate_flag] ( #$81A4 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0001 )

  loc_0CC791:
    COP [set_anim] ( #14 )
    COP [wait_anim_done]
    BRA loc_0CC791
} >
]