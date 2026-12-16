---------------------------------------------

actor_07DED0 [
  actor < #00, #00, #68, #00, #00, {

  code_07DED5:
    COP [gate_flag] ( #$8088 )
    COP [branch_if_flag] ( #$8085, &code_07DEF2 )

  loc_07DEDF:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #0D, #07, #FF, &code_07DEEA )
    BRA loc_07DEDF
} >
]

code_07DEEA {
    COP [show_dialog] ( &string_07DEFF )
    COP [set_flag] ( #$8085 )
}

code_07DEF2 {
    STZ $30
    COP [redraw_tile_rows] ( #30, #00, #00, #20, #17, #00 )
    COP [destroy_self]
    RTL 
}

string_07DEFF `[DEF][PAL:2]Guide:[N][PAL:0]You're not sightseeing![N]You're a liar, but the[N]Deity wants a sacrifice![FIN]You're a messenger of the[N]Deity, and now I'll meet[N]you. You'll be sacrificed.[N]Don't be bitter. Bye bye.[END]`