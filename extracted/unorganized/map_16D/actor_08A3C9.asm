---------------------------------------------

actor_08A3C9 [
  actor < #00, #00, #49, #00, #00, {

  code_08A3CE:
    COP [gate_flag_expr] ( #$1139, #$8142 )
    COP [solid_on]
    COP [set_interact] ( &code_08A3E7 )

  code_08A3DA:
    COP [mark_resume]
    COP [wait_facing] ( &code_08A3DA )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08A3DA
} >
]

code_08A3E7 {
    COP [show_dialog] ( &string_08A3EC )
    RTL 
}

string_08A3EC `[DEF]You're very brave.[N]This is my planet, but I[N]have feet of clay.[END]`