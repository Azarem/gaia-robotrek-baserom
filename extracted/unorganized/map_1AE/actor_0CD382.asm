---------------------------------------------

actor_0CD382 [
  actor < #0A, #00, #48, #00, #00, {

  code_0CD387:
    COP [gate_flag] ( #$832E )
    COP [solid_on]

  loc_0CD38D:
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    BRA loc_0CD38D
} >
]