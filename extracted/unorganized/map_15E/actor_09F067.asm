---------------------------------------------

actor_09F067 [
  actor < #08, #00, #49, #00, #00, {

  code_09F06C:
    COP [mask_input] ( #$FF50 )

  loc_09F070:
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    BRA loc_09F070
} >
]