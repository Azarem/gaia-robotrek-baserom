---------------------------------------------

actor_04D292 [
  actor < #00, #00, #48, #00, #00, {

  code_04D297:
    COP [load_spritemap] ( @spritemap_12D000, #00 )
    COP [set_move_profile] ( #01 )

  loc_04D2A0:
    COP [walk_to_y] ( #04, #01, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D2A0

  loc_04D2AD:
    COP [walk_to_x] ( #07, #01, #29 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D2AD

  loc_04D2BA:
    COP [walk_to_y] ( #04, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D2BA

  loc_04D2C7:
    COP [walk_to_y] ( #04, #01, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D2C7

  loc_04D2D4:
    COP [walk_to_x] ( #07, #01, #25 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D2D4

  loc_04D2E1:
    COP [walk_to_y] ( #04, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D2E1

  loc_04D2EE:
    BRA loc_04D2A0
} >
]