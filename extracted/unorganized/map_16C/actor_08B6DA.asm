---------------------------------------------

actor_08B6DA [
  actor < #00, #00, #49, #00, #00, {

  code_08B6DF:
    COP [gate_flag] ( #$8138 )
    COP [solid_on]
    COP [set_interact] ( &code_08B6F4 )

  code_08B6E9:
    COP [wait_facing] ( &code_08B6E9 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_08B6E9
} >
]

code_08B6F4 {
    COP [show_dialog] ( &string_08B6F9 )
    RTL 
}

string_08B6F9 `[DEF]You've met me before?[N][PAU:3C]Sorry, I've lost my[N]memory. I can't[N]remember anything...[END]`