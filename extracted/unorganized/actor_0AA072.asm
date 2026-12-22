---------------------------------------------

actor_0AA072 [
  actor < #00, #00, #49, #00, #00, {

  code_0AA077:
    COP [branch_if_flag] ( #$8120, &code_0AA0F3 )
    COP [branch_if_flag] ( #$810C, &code_0AA0E0 )
    LDA $0008, X
    ORA #$0100
    STA $0008, X
    COP [set_interact] ( &code_0AA106 )
    COP [solid_on]

  loc_0AA092:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8005, &code_0AA0A1 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA loc_0AA092
} >
]

code_0AA0A1 {
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AA3EA )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AA3FE )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AA45A )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AA4FB )
    COP [set_flag] ( #$810C )
    COP [show_dialog] ( &string_0AA58D )
    LDA $0008, X
    AND #$FEFF
    STA $0008, X
    COP [set_interact] ( &code_0AA10B )
    COP [unmask_input] ( #$FF50 )
    BRA code_0AA0E6
}

code_0AA0E0 {
    COP [set_interact] ( &code_0AA120 )
    COP [solid_on]
}

code_0AA0E6 {
    COP [mark_resume]
    COP [wait_facing] ( &code_0AA0E6 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0AA0E6
}

code_0AA0F3 {
    COP [set_interact] ( &code_0AA13A )
    COP [solid_on]
}

code_0AA0F9 {
    COP [mark_resume]
    COP [wait_facing] ( &code_0AA0F9 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0AA0F9
}

code_0AA106 {
    COP [show_dialog] ( &string_0AA15D )
    RTL 
}

code_0AA10B {
    COP [branch_if_companions] ( #$0002, &code_0AA158 )
    COP [branch_if_flag] ( #$810D, &code_0AA120 )
    COP [show_dialog] ( &string_0AA19C )
    COP [set_flag] ( #$810D )
    RTL 
}

code_0AA120 {
    COP [branch_if_companions] ( #$0002, &code_0AA158 )
    COP [show_dialog] ( &string_0AA262 )
    COP [set_interact] ( &code_0AA12F )
    RTL 
}

code_0AA12F {
    COP [branch_if_companions] ( #$0002, &code_0AA158 )
    COP [show_dialog] ( &string_0AA2D8 )
    RTL 
}

code_0AA13A {
    COP [branch_if_companions] ( #$0002, &code_0AA158 )
    COP [branch_if_flag] ( #$8121, &code_0AA153 )
    COP [show_dialog] ( &string_0AA317 )
    COP [set_flag] ( #$8121 )
    COP [show_dialog] ( &string_0AA3BE )
    RTL 
}

code_0AA153 {
    COP [show_dialog] ( &string_0AA3BE )
    RTL 
}

code_0AA158 {
    COP [show_dialog] ( &string_0AA5EE )
    RTL 
}

string_0AA15D `[DEF]...........[N][PAU:1E]...Hmmm, no good.[N]I can't give you[N]this......[PAU:1E]Hmmm...[END]`

string_0AA19C `[DEF][TPL:11]Huh!?[N][PAU:1E]The same face as me?[N][PAU:28]...Will[PAU:1E] you...[FIN]Do me a favor![N]That [TPL:1A],[N]please stop him.[FIN]This [PAL:2]Gateau[PAL:0], the [N][TPL:0] - [N]he must never know...[FIN]Listen, you're the only one[N]I can ask.[N][PAU:1E]If he gets the [TPL:0],[N]no telling what he'll do.[END]`

string_0AA262 `[DEF][TPL:11]I saw a woman and strange[N]people at the cave.[N][PAL:2][NAM:0]![PAL:0]...I heard.[FIN]Then they attacked.[N]They thought I was you.[N][PAU:1E]...But that woman[PAU:1E] and the[N][TPL:0]...[END]`

string_0AA2D8 `[DEF][TPL:11]I worry about her, but[N]Gateau is more dangerous.[N]Please, stop him![END]`

string_0AA317 `[DEF][TPL:11]We meet again.[N][PAU:1E]I know, the [TPL:0][N]was stolen by Gateau.[FIN]I have a favor to ask.[N]Follow Cookie,[N]and stop Gateau.[FIN]You're the only one who[N]can stop Gateau...[N]If you don't, something[N]awful will happen.[END]`

string_0AA3BE `[DEF]We've only just met,[N]but I feel as if I [N]know you well.[END]`

string_0AA3EA `[DEF][TPL:11][DLY:6]....Uhhn... [NXT]`

string_0AA3FC `[DLY:0]`

string_0AA3FE `[DEF][TPL:11]...Na...[PAU:32]Napoleon?[FIN][TPL:C]You're awake![N][PAU:1E]Yes, it's me,[N]Napoleon![FIN]What have you been doing?[N]What's happened?[N]Please tell me.[NXT]`

string_0AA45A `[TPL:11]The ship...[PAU:1E] went out[N][PAU:1E]of control [PAU:1E]and [N]fell into a cave...[N]What about your ship?[FIN]I left a blueprint of[N]the new engine in there.[N][PAU:1E]...OK...[PAU:14] Then... [N][PAU:14]A... [PAU:1E][PAL:3]Woman[PAL:0] came...[NXT]`

string_0AA4FB `[DEF]Ah![PAU:1E] She stole[N][PAU:1E]the [TPL:0]![N]We gotta go!![FIN][TPL:C]I see! But you[N][PAU:1E]have to take it[N]easy now...[FIN]I'll get[N]the [TPL:0][N]back for you.[FIN]I'll go tell Cookie and[N]Gateau right away.[N]I'll be back![NXT]`

string_0AA58D `[DEF][TPL:11][DLY:1]...Gateau...?[N][PAU:28]Gateau is here?[FIN]Wait, Napoleon![N][PAU:1E]Don't tell Gateau![N]Napoleon! Don't go![N][PAU:28][DLY:6]Oh, no...[DLY:0][END]`

string_0AA5EE `[DEF]Oh, how cute.[END]`