?BANK 08

?INCLUDE 'actor_089B53'

---------------------------------------------

actor_0880D0 [
  actor < #00, #00, #49, #80, #00, {

  code_0880D5:
    COP [branch_if_flag] ( #$80D2, &code_088117 )
    COP [gate_flag_expr] ( #$40CE, #$00D3 )
    COP [solid_on_at] ( #FC, #09 )
    COP [solid_on]
    COP [set_interact] ( &code_08812D )

  code_0880EB:
    COP [mark_resume]
    COP [wait_facing] ( &code_0880EB )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #17, #0C, #FF, &code_0880FF )
    BRA code_0880EB
} >
]

code_0880FF {
    COP [branch_if_pad_clear] ( #$0400, &code_0880EB )
    COP [branch_if_companions] ( #$0002, &code_088111 )
    COP [show_dialog] ( &string_0881D1 )
    BRA code_0880EB
}

code_088111 {
    COP [show_dialog] ( &string_088201 )
    BRA code_0880EB
}

code_088117 {
    COP [teleport_xy_facing] ( #19, #05, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_088138 )

  code_088122:
    COP [wait_facing] ( &code_088122 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_088122
}

code_08812D {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088143 )
    RTL 
}

code_088138 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088185 )
    RTL 
}

string_088143 `[DEF]Some guys called Hackers[N]came and took over the[N]Mayor's house. What's[N]happened to the Mayor?[END]`

string_088185 `[DEF]Now the Mayor seems[N]to be doing his job a[N]little better than he[N]was before...[FIN]...[PAU:1E] Well, a little bit.[END]`

string_0881D1 `[DEF]Hey, kid, there are[N]guards out there. It's[N]dangerous to go out.[END]`

string_088201 `[DEF]Hey hey, Mr.Mouse.[N]Guards out there. It's[N]dangerous to go out.[END]`