?INCLUDE 'chunk_018000'

---------------------------------------------

actor_07A382 [
  actor < #00, #00, #49, #80, #00, {

  code_07A387:
    COP [solid_on]
    COP [set_interact] ( &code_07A398 )

  code_07A38D:
    COP [wait_facing] ( &code_07A38D )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_07A38D
} >
]

code_07A398 {
    COP [branch_if_companions] ( #$0002, &code_07A404 )
    COP [branch_if_flag] ( #$81BD, &code_07A3FF )
    COP [branch_if_flags] ( #$11BB, #$01BD, &code_07A3C7 )
    COP [branch_if_flag] ( #$81BC, &code_07A3BB )
    COP [show_dialog] ( &string_07A409 )
    COP [set_flag] ( #$81BA )
    RTL 
}

code_07A3BB {
    COP [show_dialog] ( &string_07A455 )
    COP [set_flag] ( #$01BC )
    COP [set_flag] ( #$81BB )
}

code_07A3C7 {
    COP [claim_id] ( #09, &code_07A3FA )
    COP [show_dialog] ( &string_07A4C8 )
    COP [set_flag] ( #$81BD )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_07A3EC
    RTL 

  loc_07A3EC:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [unmask_input] ( #$FFF0 )
    COP [set_resume] ( @code_07A38D )
    RTL 
}

code_07A3FA {
    COP [show_dialog] ( &string_07A49C )
    RTL 
}

code_07A3FF {
    COP [show_dialog] ( &string_07A521 )
    RTL 
}

code_07A404 {
    COP [show_dialog] ( &string_07A552 )
    RTL 
}

string_07A409 `[DEF]I'm so unhappy![N]My pretty Katrina... ..Oh,[N][PAU:3C]it's my chicken's name.[N][PAU:1E]But [PAU:1E]she's not here![END]`

string_07A455 `[DEF]Ka..[PAU:1E]Katrina!![N]Where are you![N]I'm worried about you!![FIN]You found her?[N]Thank you![N]I'll give you something![NXT]`

string_07A49C `[DEF]Your inventory's full.[N]Come back when you're[N]not carrying so much![END]`

string_07A4C8 `[DEF]Katrina picked this up[N]from somewhere.[N]I'll give it to you to[N]show my gratitude![FIN] [NAM:0] got the[N][PAL:2] Blade 2[PAL:0]!`

string_07A521 `[DEF]Chickens are so cute.[N]I'm relieved just[N]seeing her.[END]`

string_07A552 `[DEF]Chickens are 10 times[N]cuter than mice.[END]`