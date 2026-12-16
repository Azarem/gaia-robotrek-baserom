---------------------------------------------

actor_06C141 [
  actor < #00, #00, #49, #00, #00, {

  code_06C146:
    COP [gate_flag_expr] ( #$117E, #$816B )

  loc_06C14C:
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    BRA loc_06C14C
} >
]