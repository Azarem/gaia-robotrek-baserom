?BANK 06

?INCLUDE 'actor_068167'

---------------------------------------------

actor_06820E [
  actor < #00, #00, #49, #00, #00, {

  code_068213:
    COP [gate_flag] ( #$012A )
    COP [solid_on]
    COP [set_interact] ( &actor_068167.code_068191 )

  code_06821D:
    COP [wait_facing] ( &code_06821D )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_06821D
} >
]