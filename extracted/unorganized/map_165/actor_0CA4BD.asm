---------------------------------------------

actor_0CA4BD [
  actor < #00, #00, #49, #80, #00, {

  code_0CA4C2:
    COP [solid_on]
    COP [set_interact] ( &code_0CA4D3 )

  code_0CA4C8:
    COP [wait_facing] ( &code_0CA4C8 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CA4C8
} >
]

code_0CA4D3 {
    COP [branch_if_companions] ( #$0002, &code_0CA4ED )
    COP [show_dialog] ( &string_0CA4F2 )
    COP [set_interact] ( &code_0CA4E2 )
    RTL 
}

code_0CA4E2 {
    COP [branch_if_companions] ( #$0002, &code_0CA4ED )
    COP [show_dialog] ( &string_0CA54C )
    RTL 
}

code_0CA4ED {
    COP [show_dialog] ( &string_0CA5A9 )
    RTL 
}

string_0CA4F2 `[DF2]Welcome to Kirara.[N]Lost books from all[N]time periods are[N]collected here.[FIN]You'll probably find[N]what you need here.[N]Well, come in.[END]`

string_0CA54C `[DF2]What?[PAU:14] We've met[N]somewhere before?[N][PAU:14]......Right.[N][PAU:14]I feel that way too.[FIN]I feel that we met[N]long, long ago...[END]`

string_0CA5A9 `[DEF]Ah, little mouse.[N]Welcome to Kirara.[END]`