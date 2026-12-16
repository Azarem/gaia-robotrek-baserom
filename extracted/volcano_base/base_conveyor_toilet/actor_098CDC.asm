---------------------------------------------

actor_098CDC [
  actor < #00, #00, #49, #00, #00, {

  code_098CE1:
    COP [gate_flag_expr] ( #$1087, #$8084 )
    COP [solid_on]
    COP [set_interact] ( &code_098D48 )

  code_098CED:
    COP [solid_on_at] ( #FA, #01 )
    COP [branch_if_at_xy_facing] ( #0D, #02, #FF, &code_098D2F )
    COP [wait_facing] ( &code_098CED )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #08, #08, #FF, &code_098D19 )
    COP [branch_if_flag] ( #$8001, &code_098CED )
    COP [branch_if_in_rect] ( #7F, #$070B, #$090E, &code_098D25 )
    BRA code_098CED
} >
]

code_098D19 {
    COP [branch_if_pad_clear] ( #$0800, &code_098CED )
    COP [show_dialog] ( &string_098DE9 )
    BRA code_098CED
}

code_098D25 {
    COP [show_dialog] ( &string_098D4D )
    COP [set_flag] ( #$8001 )
    BRA code_098CED
}

code_098D2F {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_pad_clear] ( #$0800, &code_098CED )
    COP [show_dialog] ( &string_098E1B )
    COP [set_flag] ( #$8088 )
    COP [set_flag] ( #$8096 )
    BRA code_098CED
}

code_098D48 {
    COP [show_dialog] ( &string_098DA7 )
    RTL 
}

string_098D4D `[DEF][TPL:3]If you want to escape, go[N]this way. This is the[N]garbage chute.[FIN]It comes out in[N]the volcano somewhere.[END]`

string_098DA7 `[DEF][TPL:3]What? It smells? All you[N]do is complain. I'll turn[N]you over to the soldiers.[END]`

string_098DE9 `[DEF][TPL:3]Ooh, no![N]That's the executive[N]toilet. The exit is here![END]`

string_098E1B `[DEF][TPL:3]Well, [NAM:0]![N]Take care.[END]`