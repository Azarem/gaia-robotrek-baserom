---------------------------------------------

actor_06F05E [
  actor < #00, #00, #49, #00, #00, {

  code_06F063:
    COP [gate_flag_expr] ( #$106B, #$807A )
    COP [set_interact] ( &code_06F07A )
    COP [solid_on]

  code_06F06F:
    COP [wait_facing] ( &code_06F06F )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_06F06F
} >
]

code_06F07A {
    COP [branch_if_flag] ( #$806F, &code_06F09B )
    COP [branch_if_flag] ( #$8456, &code_06F096 )
    COP [show_dialog] ( &string_06F0A0 )
    STZ $30
    COP [give_reward] ( #$0056 )
    COP [queue_player_script] ( #04, #$0000 )
    RTL 
}

code_06F096 {
    COP [show_dialog] ( &string_06F138 )
    RTL 
}

code_06F09B {
    COP [show_dialog] ( &string_06F17C )
    RTL 
}

string_06F0A0 `[DEF][TPL:F]Ah, I'm saved. We can[N]talk later, right now[N]just look for Parsley.[FIN]He seems to have taken[N]the [PAL:2]Clock Tower Key[PAL:0][N]from them.[FIN]Maybe there's a[N]connection between the[N][TPL:0] and those guys.[FIN][JMP:&string_06F138+M]`

string_06F138 `[DEF][TPL:F][::]Parsley hides what he[N]finds. If I could talk to[N]him he could tell me[FIN]where he put it...[END]`

string_06F17C `[DEF][TPL:F]You found the Key?[N]Good![N]By the way,[FIN]that journalist came. She[N]saw a doll disappear[N]in the Clock Tower.[N][PAU:14]...What is it?[END]`