?BANK 07

---------------------------------------------

actor_07A07A [
  actor < #00, #00, #49, #00, #00, {

  code_07A07F:
    COP [gate_flag_expr] ( #$10D4, #$80D8 )
    COP [solid_on]
    COP [set_interact] ( &code_07A0D5 )

  code_07A08B:
    COP [branch_if_flag] ( #$8001, &code_07A09C )
    COP [wait_facing] ( &code_07A08B )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_07A08B
} >
]

code_07A09C {
    COP [set_flag] ( #$80D8 )
    COP [set_anim_spd] ( #07, #02 )
    COP [wait_anim_frames]
    COP [solid_off]
    STZ $30

  loc_07A0AA:
    COP [walk_seeks] ( #03, #01, #04, #01 )
    COP [wait_anim_done]
    BRA loc_07A0AA

  loc_07A0B4:
    COP [walk_to_x] ( #06, #02, #37 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07A0B4

  loc_07A0C1:
    COP [unmask_input] ( #$FF50 )

  loc_07A0C5:
    COP [walk_to_y] ( #04, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07A0C5

  loc_07A0D2:
    COP [destroy_self]
    RTL 
}

code_07A0D5 {
    COP [branch_if_companions] ( #$0002, &code_07A11E )
    COP [branch_if_flag] ( #$80D6, &code_07A0E6 )
    COP [show_dialog] ( &string_07A123 )
    RTL 
}

code_07A0E6 {
    COP [branch_if_flag] ( #$80D7, &code_07A0F5 )
    COP [show_dialog] ( &string_07A166 )
    COP [set_flag] ( #$80D7 )
    RTL 
}

code_07A0F5 {
    COP [branch_if_focus_id] ( #4A, &code_07A109 )
    COP [branch_if_focus_id] ( #00, &code_07A104 )
    COP [show_dialog] ( &string_07A1F8 )
    RTL 
}

code_07A104 {
    COP [show_dialog] ( &string_07A228 )
    RTL 
}

code_07A109 {
    COP [show_dialog] ( &string_07A24C )
    COP [release_id] ( #4A )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$8001 )
    COP [mask_input] ( #$FF50 )
    RTL 
}

code_07A11E {
    COP [show_dialog] ( &string_07A2CB )
    RTL 
}

string_07A123 `[DEF]What do you want?[N]We found this crab! We're[N]going to tease it for a[N]while. Go away![END]`

string_07A166 `[DEF]What? Don't mistreat[N]the crab?? But it's fun![N][PAU:1E][DLY:9]...[DLY:0] OK, we'll stop.[N]But it's gonna cost you![FIN]You're an inventor? An[N][PAL:2]Invention[PAL:0] would do.[N]Give me some good[N][PAL:2]Equipment[PAL:0].[END]`

string_07A1F8 `[DEF]What's that?[N]No, not that![N]It's so much fun[N]to tease them.[END]`

string_07A228 `[DEF]If you have something[N]good, give it to us.[END]`

string_07A24C `[DEF][DLY:1]What's that!?[N][PAU:1E][DLY:0]What? It makes a loud[N]noise and scares people?[N][PAU:1E]Cool! Give us that![FIN] [NAM:0] has lost[N] the [PAL:2]Surprise Horn[PAL:0]![FIN][N]Wow!![N]Let's play with that![END]`

string_07A2CB `[DEF]We can tease this[N]mouse, too![END]`