?BANK 05

?INCLUDE 'actor_05FBEB'

---------------------------------------------

actor_05DD13 [
  actor < #01, #00, #49, #00, #00, {

  code_05DD18:
    COP [gate_flag] ( #$80BE )
    COP [solid_on]
    COP [set_interact] ( &code_05DD2F )

  code_05DD22:
    COP [mark_resume]
    COP [wait_facing] ( &code_05DD22 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05DD22
} >
]

code_05DD2F {
    COP [branch_if_companions] ( #$0002, &actor_05FBEB.code_05FCD2 )
    COP [show_dialog] ( &string_05DD3A )
    RTL 
}

string_05DD3A `[DEF]Hey, kid.[N]Only employees past[N]this point.[END]`