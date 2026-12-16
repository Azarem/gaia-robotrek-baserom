---------------------------------------------

actor_0AC613 [
  actor < #00, #00, #49, #00, #00, {

  code_0AC618:
    COP [gate_flag] ( #$80E5 )

  loc_0AC61C:
    COP [mark_resume]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0AC61C
} >
]