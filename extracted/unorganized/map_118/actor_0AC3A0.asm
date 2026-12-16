?BANK 0A

?INCLUDE 'actor_0AC32F'

---------------------------------------------

actor_0AC3A0 [
  actor < #00, #00, #49, #00, #00, {

  code_0AC3A5:
    COP [gate_flag] ( #$80E5 )
    COP [solid_on]
    COP [set_interact] ( &actor_0AC32F.code_0AC368 )
    COP [solid_on_at] ( #FE, #00 )
    COP [solid_on_at] ( #FF, #00 )
    COP [solid_on_at] ( #01, #00 )

  loc_0AC3BB:
    COP [mark_resume]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0AC3BB
} >
]