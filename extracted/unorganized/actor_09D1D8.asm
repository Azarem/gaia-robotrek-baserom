---------------------------------------------

actor_09D1D8 [
  actor < #00, #00, #49, #00, #00, {

  code_09D1DD:
    COP [solid_on]
    COP [set_interact] ( &code_09D1F7 )

  code_09D1E3:
    COP [mark_resume]
    COP [wait_facing] ( &code_09D1E3 )
    COP [wander_rect] ( #00, #1E, #00, #2E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_09D1E3
} >
]

code_09D1F7 {
    COP [branch_if_companions] ( #$0002, &code_09D21E )
    COP [branch_if_flag] ( #$8119, &code_09D208 )
    COP [show_dialog] ( &string_09D223 )
    RTL 
}

code_09D208 {
    COP [branch_if_companions] ( #$0002, &code_09D21E )
    COP [branch_if_flag] ( #$0001, &code_09D219 )
    COP [show_dialog] ( &string_09D25A )
    RTL 
}

code_09D219 {
    COP [show_dialog] ( &string_09D2CA )
    RTL 
}

code_09D21E {
    COP [show_dialog] ( &string_09D34E )
    RTL 
}

string_09D223 `[DEF][TPL:13]I'm a Jack-of-all-trades.[N]I do lots of things[N]for the Count.[END]`

string_09D25A `[DEF][TPL:13]Well,[PAU:1E] you made me[N]this trick doll to help me[N]in my work?[FIN]Thank you, thank you...[N][PAU:1E]If that's what[N]you think, I'm grateful[N]for it.[END]`

string_09D2CA `[DEF][TPL:13]Really...[N][PAU:1E]Thanks to it I've made[N]progress in my work...[FIN]Amazing it works so hard[N]without getting tired.[N][PAU:1E]My master also enjoys[N]watching it work.[END]`

string_09D34E `[DEF]Huh?...Mouse?[END]`