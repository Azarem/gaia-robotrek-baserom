---------------------------------------------

actor_09CE8F [
  actor < #00, #00, #49, #00, #00, {

  code_09CE94:
    COP [set_flag] ( #$8383 )
    COP [solid_on]
    COP [set_interact] ( &code_09CEAB )

  code_09CE9E:
    COP [mark_resume]
    COP [wait_facing] ( &code_09CE9E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_09CE9E
} >
]

code_09CEAB {
    COP [branch_if_companions] ( #$0002, &code_09CF1A )
    COP [branch_if_flag] ( #$8119, &code_09CEDB )
    COP [branch_if_focus_id] ( #50, &code_09CEEB )
    COP [show_dialog] ( &string_09CF1F )
    COP [set_interact] ( &code_09CEC5 )
    RTL 
}

code_09CEC5 {
    COP [branch_if_companions] ( #$0002, &code_09CF1A )
    COP [branch_if_flag] ( #$8119, &code_09CEDB )
    COP [branch_if_focus_id] ( #50, &code_09CEEB )
    COP [show_dialog] ( &string_09CFBD )
    RTL 
}

code_09CEDB {
    COP [branch_if_flag] ( #$0001, &code_09CEE6 )
    COP [show_dialog] ( &string_09CFF1 )
    RTL 
}

code_09CEE6 {
    COP [show_dialog] ( &string_09D013 )
    RTL 
}

code_09CEEB {
    COP [show_dialog] ( &string_09D061 )
    COP [choice_menu] ( #$0202, &code_list_09CEF6 )
    RTL 
}

code_list_09CEF6 [
  &code_09CF15   ;00
  &code_09CEFC   ;01
  &code_09CF15   ;02
]

code_09CEFC {
    COP [show_dialog] ( &string_09D134 )
    COP [set_flag] ( #$8324 )
    COP [set_flag] ( #$8325 )
    COP [set_flag] ( #$8119 )
    COP [set_flag] ( #$8001 )
    COP [add_gp] ( #$5000 )
    RTL 
}

code_09CF15 {
    COP [show_dialog] ( &string_09D0F2 )
    RTL 
}

code_09CF1A {
    COP [show_dialog] ( &string_09D1C0 )
    RTL 
}

string_09CF1F `[DEF][TPL:14]Ah! The magician![N]Welcome[N]Please, [PAU:1E]come in.[FIN]... I should say,[N]but this house isn't[N]finished yet.[FIN]Igor's working on it[N]by himself.[FIN]Hey! Hey! [N][PAU:1E]Do you know of any[N]good help around? ...[END]`

string_09CFBD `[DEF][TPL:14]Hey, magician. If you[N]know anyone dependable[N]bring them around.[END]`

string_09CFF1 `[DEF][TPL:14]Thank you.[N]Now Igor can[N]have a little break.[END]`

string_09D013 `[DEF][TPL:14]Hey, kid![N]That Magic Doll[N]can really work![FIN]This part of the house[N]will be finished soon.[N]Thank you.[END]`

string_09D061 `[DEF][TPL:14]...Hey,[N]you have a strange thing[N]with you.[FIN]Huh? This doll can[N]help humans?[N][PAU:1E]Can it even[N]build a house?[FIN]Kid! Would you loan me[N]this thing?[N] Sure.[N] I don't think so.`

string_09D0F2 `[CLR]You're cold-hearted![N][PAU:1E]If you change your mind[N]bring me your doll again.[N]I'll reward you.[END]`

string_09D134 `[CLR]Is that true?[N][PAU:1E]Thanks, I'll take it.[N]It will be a big help[N]to Igor, too.[FIN]I must reward you.[N][PAU:1E]It's not much, but please[N]take it. Thank you.[FIN][N] [NAM:0] received [PAL:2]5000 GP[PAL:0]![END]`

string_09D1C0 `[DEF]Oh, what a [N]friendly Mouse.[END]`