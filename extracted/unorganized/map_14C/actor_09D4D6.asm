?INCLUDE 'chunk_038000'

---------------------------------------------

actor_09D4D6 [
  actor < #00, #00, #48, #00, #00, {

  code_09D4DB:
    COP [set_flag] ( #$8000 )
    COP [encounter_gate] ( #$0000, #$C0FE, @code_09D57D, @code_09D544 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [companion_sprite_reset]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [branch_if_companions] ( #$0002, &code_09D532 )
    COP [show_dialog] ( &string_09D5A8 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09D663 )

  loc_09D512:
    COP [combat_result_poll] ( #08 )

  loc_09D515:
    COP [walk_to_y] ( #08, #01, #1C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09D515

  loc_09D522:
    LDA $0006, X
    ORA #$0201
    STA $0006, X
    COP [unmask_input] ( #$FF50 )
    COP [mark_resume]
    RTL 
} >
]

code_09D532 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09D73A )
    COP [start_screen_effect_vy] ( #01, #01, #20, #01 )
    COP [mark_resume]
    RTL 
}

code_09D544 {
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [solid_on]
    COP [solid_on_at] ( #01, #01 )
    COP [solid_on_at] ( #FF, #01 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_09D6D3 )
    COP [unmask_input] ( #$FF50 )

  loc_09D563:
    COP [mark_resume]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_pad] ( #$0B00, &code_09D572 )
    BRA loc_09D563
}

code_09D572 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09D6F5 )
    BRA loc_09D512
}

code_09D57D {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim_spd] ( #14, #0A )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09D718 )
    COP [set_flag] ( #$8001 )

  loc_09D598:
    COP [walk_to_y] ( #18, #01, #01 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09D598

  loc_09D5A5:
    COP [destroy_self]
    RTL 
}

string_09D5A8 `[DF2][PAL:3]Woman:[N][PAL:0]What, [PAU:1E]I can't pass?[N]But someone's sick...[N][PAU:1E]If I don't hurry home...[FIN][TPL:8]Forget about him![N]How about me?[FIN]Huh? That's not a[N]nice thing to say![FIN][PAL:3]Woman:[N][PAL:0]Uhmmm... Oh my...[N].......Uhmmm...[N][PAU:1E][DLY:1]You....![DLY:0][END]`

string_09D663 `[DFT][TPL:8]Hmmm![FIN][PAU:1E]What is this?[N]An Eavesdropper![N]Well, now for some fun![FIN]I'm a [PAL:2]theft ring[PAL:0][N]member![N]You cross me, and[N]you'll be sorry![END]`

string_09D6D3 `[DFT][TPL:8]The coward[N]has to go home[N]and sleep.[END]`

string_09D6F5 `[DFT][TPL:8]You don't give up![N]I'll take you on again![N]Come on![END]`

string_09D718 `[DFT][TPL:8]Wow![N]I'll tell Rose![N]Remember that!![END]`

string_09D73A `[DEF]Hmmm! What, little mouse![N]Get out![END]`