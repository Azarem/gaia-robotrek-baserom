?BANK 07

?INCLUDE 'actor_07A07A'

---------------------------------------------

actor_07A2E8 [
  actor < #00, #00, #49, #00, #00, {

  code_07A2ED:
    COP [gate_flag_expr] ( #$10D4, #$80D8 )
    COP [solid_on]
    COP [set_interact] ( &actor_07A07A.code_07A0D5 )

  code_07A2F9:
    COP [branch_if_flag] ( #$8001, &code_07A30A )
    COP [wait_facing] ( &code_07A2F9 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_07A2F9
} >
]

code_07A30A {
    COP [solid_off]
    STZ $30

  loc_07A30E:
    COP [walk_seeks] ( #03, #01, #04, #01 )
    COP [wait_anim_done]
    BRA loc_07A30E

  loc_07A318:
    COP [walk_to_x] ( #06, #02, #37 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07A318

  loc_07A325:
    COP [walk_to_y] ( #04, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07A325

  loc_07A332:
    COP [destroy_self]
    RTL 
}