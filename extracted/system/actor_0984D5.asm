---------------------------------------------

actor_0984D5 [
  actor < #00, #00, #49, #00, #00, {

  code_0984DA:
    COP [gate_flag] ( #$80B0 )
    COP [solid_on]
    COP [set_interact] ( &code_0984EF )

  code_0984E4:
    COP [wait_facing] ( &code_0984E4 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_0984E4
} >
]

code_0984EF {
    COP [show_dialog] ( &string_0984F4 )
    RTL 
}

string_0984F4 `[DEF]Of course nothing is[N]certain in life. I learned[N]a lot. Ha ha.[END]`