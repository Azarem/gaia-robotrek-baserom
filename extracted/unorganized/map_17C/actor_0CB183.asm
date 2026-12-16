?BANK 0C

?INCLUDE 'actor_0CB866'

---------------------------------------------

actor_0CB183 [
  actor < #00, #00, #49, #00, #00, {

  code_0CB188:
    COP [gate_flag] ( #$8141 )
    COP [solid_on]
    COP [set_interact] ( &code_0CB19D )

  code_0CB192:
    COP [wait_facing] ( &code_0CB192 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0CB192
} >
]

code_0CB19D {
    COP [branch_if_companions] ( #$0002, &actor_0CB866.code_0CB8B8 )
    COP [show_dialog] ( &string_0CB1A8 )
    RTL 
}

string_0CB1A8 `[DEF]Authorized Personnel[N]Only![END]`