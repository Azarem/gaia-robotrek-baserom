---------------------------------------------

actor_08B8BC [
  actor < #00, #00, #49, #00, #00, {

  code_08B8C1:
    COP [gate_flag_expr] ( #$1138, #$014C )
    COP [branch_if_flag] ( #$814C, &code_08B8E0 )
    COP [branch_if_flag] ( #$0136, &code_08B8D8 )
    COP [teleport_xy_facing] ( #08, #28, #00 )
} >
]

code_08B8D8 {
    COP [solid_on]
    COP [set_interact] ( &code_08B928 )
    BRA code_08B8E6
}

code_08B8E0 {
    COP [set_interact] ( &code_08B94C )
    COP [solid_on]
}

code_08B8E6 {
    COP [branch_if_flags] ( #$1138, #$014C, &code_08B90A )
    COP [branch_if_flag] ( #$8005, &code_08B8FF )
    COP [wait_facing] ( &code_08B8E6 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08B8E6
}

code_08B8FF {
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    COP [set_flag] ( #$0005 )
    BRA code_08B8E6
}

code_08B90A {
    COP [solid_off]
    STZ $30

  loc_08B90E:
    COP [walk_seeks] ( #00, #02, #08, #01 )
    COP [wait_anim_done]
    BRA loc_08B90E

  loc_08B918:
    COP [walk_to_y] ( #08, #01, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08B918

  loc_08B925:
    COP [destroy_self]
    RTL 
}

code_08B928 {
    COP [branch_if_flag] ( #$8134, &code_08B933 )
    COP [show_dialog] ( &string_08B951 )
    RTL 
}

code_08B933 {
    COP [branch_if_flag] ( #$8136, &code_08B93E )
    COP [show_dialog] ( &string_08B99B )
    RTL 
}

code_08B93E {
    COP [show_dialog] ( &string_08B9ED )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$8137 )
    RTL 
}

code_08B94C {
    COP [show_dialog] ( &string_08BAF4 )
    RTL 
}

string_08B951 `[DEF][TPL:15]Welcome.[N]This is Choco's Lab Chief.[FIN]Please give the Tetron[N]to him.[N]He'll take care of it.[END]`

string_08B99B `[DEF][TPL:15]The [TPL:0] will[N]be combined, bringing[N]back their former power.[FIN][NAM:0], [N]would you like to[N]take a look, too?[END]`

string_08B9ED `[DEF][TPL:15]Oh... how embarrassing...[N][PAU:1E]When you get old you can't[N]stand up for long...[FIN]Did you see the Lab?[N]I hope they get something[N]from the Tetron...[FIN]Gateau from the Lab?[N][PAU:1E]He's a hard worker. I[N]think Tira's kind of[N]interested in him.[FIN]I heard about someone[N]with the same name who[N]tried to steal the Tetron.[N][PAU:1E]Maybe just a coincidence.[END]`

string_08BAF4 `[DEF][TPL:15]Now I can see a[N]ray of hope.[N]Thank you.[END]`