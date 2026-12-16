---------------------------------------------

actor_08A7F0 [
  actor < #01, #00, #49, #00, #00, {

  code_08A7F5:
    COP [gate_flag_expr] ( #$114B, #$814C )

  loc_08A7FB:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_08A7FB
} >
]