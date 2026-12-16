?BANK 07

?INCLUDE 'actor_07A07A'

---------------------------------------------

actor_07A335 [
  actor < #00, #00, #49, #00, #00, {

  code_07A33A:
    COP [gate_flag_expr] ( #$10D4, #$80D8 )
    COP [solid_on]
    COP [set_interact] ( &actor_07A07A.code_07A0D5 )

  code_07A346:
    COP [branch_if_flag] ( #$8001, &code_07A357 )
    COP [wait_facing] ( &code_07A346 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_07A346
} >
]

code_07A357 {
    COP [solid_off]
    STZ $30

  loc_07A35B:
    COP [walk_seeks] ( #03, #00, #04, #01 )
    COP [wait_anim_done]
    BRA loc_07A35B

  loc_07A365:
    COP [walk_to_x] ( #06, #02, #37 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07A365

  loc_07A372:
    COP [walk_to_y] ( #04, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07A372

  loc_07A37F:
    COP [destroy_self]
    RTL 
}