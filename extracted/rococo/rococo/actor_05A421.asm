?BANK 05

?INCLUDE 'actor_05FBEB'

---------------------------------------------

actor_05A421 [
  actor < #00, #00, #49, #00, #00, {

  code_05A426:
    COP [gate_flag_expr] ( #$1129, #$812A )
    COP [set_interact] ( &code_05A43D )
    COP [solid_on]

  code_05A432:
    COP [wait_facing] ( &code_05A432 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05A432
} >
]

code_05A43D {
    COP [branch_if_companions] ( #$0002, &actor_05FBEB.code_05FCD2 )
    COP [show_dialog] ( &string_05A448 )
    RTL 
}

string_05A448 `[DEF]When the earthquake came[N]I was trying to get away[N]when I saw some kind of[N]light in the forest![END]`