---------------------------------------------

actor_07BE02 [
  actor < #00, #00, #49, #00, #00, {

  code_07BE07:
    COP [gate_flag] ( #$8087 )
    COP [solid_on]
    COP [set_interact] ( &code_07BE1C )

  code_07BE11:
    COP [wait_facing] ( &code_07BE11 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_07BE11
} >
]

code_07BE1C {
    COP [branch_if_flag] ( #$8081, &code_07BE2B )
    COP [show_dialog] ( &string_07BE30 )
    COP [set_flag] ( #$8081 )
    RTL 
}

code_07BE2B {
    COP [show_dialog] ( &string_07BEBB )
    RTL 
}

string_07BE30 `[DEF]Oh, [NAM:0]. Did you[N]get an invitation too?[N]Me? This is one of my[N]jobs. Ha ha ha.[FIN]Did [PAL:3]Rose[PAL:0] turn up?[N]We're to go to the ocean.[N][PAU:14]... I mean,[N]on a guided tour.[END]`

string_07BEBB `[DEF]If you find Rose, tell[N]her to come back here.[N]It's a good day for[N]inspection, but...[END]`