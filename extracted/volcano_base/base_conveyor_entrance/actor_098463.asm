---------------------------------------------

actor_098463 [
  actor < #00, #00, #49, #00, #00, {

  code_098468:
    COP [gate_flag] ( #$80B0 )
    COP [solid_on]
    COP [set_interact] ( &code_09847D )

  code_098472:
    COP [wait_facing] ( &code_098472 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_098472
} >
]

code_09847D {
    COP [show_dialog] ( &string_098482 )
    RTL 
}

string_098482 `[DEF]This is a sightseeing[N]tour!? We've been[N]cheated! What next!? It's[N]pitch black in there![END]`