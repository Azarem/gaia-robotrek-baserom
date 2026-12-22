?BANK 05

?INCLUDE 'actor_05B785'
?INCLUDE 'chunk_018000'

---------------------------------------------

actor_05ED87 [
  actor < #00, #00, #49, #80, #00, {

  code_05ED8C:
    COP [gate_flag_expr] ( #$10C2, #$00CC )
    COP [gate_flag_expr] ( #$1027, #$0048 )
    COP [branch_if_flag] ( #$8048, &code_05EE03 )
    COP [gate_flag] ( #$8024 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [teleport_xy_facing] ( #09, #12, #00 )
    COP [delay_frames] ( #$001E )

  loc_05EDB3:
    COP [walk_to_y] ( #08, #01, #1C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05EDB3

  loc_05EDC0:
    COP [walk_to_x] ( #0A, #02, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05EDC0

  loc_05EDCD:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [solid_on]
    COP [solid_on_at] ( #FF, #01 )
    COP [solid_on_at] ( #01, #01 )
    COP [show_dialog] ( &string_05F139 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8017 )
    COP [set_interact] ( &code_05EECD )
} >
]

code_05EDEC {
    COP [mark_resume]
    COP [wait_facing] ( &code_05EDEC )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_pad_clear] ( #$0B00, &code_05EDEC )
    COP [show_dialog] ( &string_05F16B )
    BRA code_05EDEC
}

code_05EE03 {
    COP [set_interact] ( &code_05EEAB )
}

code_05EE07 {
    COP [solid_on]
    COP [wait_facing] ( &code_05EE07 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #07, #1C, #FF, &code_05EE1B )
    BRA code_05EE07
}

code_05EE1B {
    COP [branch_if_flags] ( #$10DE, #$00DF, &code_05EE25 )
    BRA code_05EE07
}

code_05EE25 {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_05F1AC )
    COP [solid_off]

  loc_05EE2F:
    COP [walk_to_y] ( #08, #01, #1C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05EE2F

  loc_05EE3C:
    COP [walk_to_x] ( #0A, #02, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05EE3C

  loc_05EE49:
    COP [start_screen_effect] ( #01, #01, #01 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
}

code_05EE53 {
    COP [claim_id] ( #5D, &code_05EE86 )
    COP [show_dialog] ( &string_05F1B7 )
    COP [set_flag] ( #$80DF )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_05EE78
    RTL 

  loc_05EE78:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [set_interact] ( &code_05EEE8 )
    COP [unmask_input] ( #$FF50 )
    BRA code_05EE9E
}

code_05EE86 {
    COP [set_interact] ( &code_05EEF3 )
    COP [show_dialog] ( &string_05F205 )
    COP [solid_on_at] ( #FF, #01 )
    COP [solid_on_at] ( #01, #01 )
    COP [solid_on_at] ( #00, #02 )
    COP [unmask_input] ( #$0F40 )
}

code_05EE9E {
    COP [mark_resume]
    COP [wait_facing] ( &code_05EE9E )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05EE9E
}

code_05EEAB {
    COP [branch_if_companions] ( #$0002, &actor_05B785.code_05B872 )
    COP [branch_if_flag] ( #$80E0, &code_05EEC8 )
    COP [branch_if_flag] ( #$80DE, &code_05EEE8 )
    COP [branch_if_flag] ( #$80DD, &code_05EED2 )
    COP [show_dialog] ( &string_05EF09 )
    RTL 
}

code_05EEC8 {
    COP [show_dialog] ( &string_05EF87 )
    RTL 
}

code_05EECD {
    COP [show_dialog] ( &string_05F16B )
    RTL 
}

code_05EED2 {
    COP [branch_if_focus_id] ( #5C, &code_05EEDC )
    COP [show_dialog] ( &string_05EFFF )
    RTL 
}

code_05EEDC {
    COP [release_id] ( #5C )
    COP [set_flag] ( #$80DE )
    COP [show_dialog] ( &string_05F068 )
    RTL 
}

code_05EEE8 {
    COP [branch_if_companions] ( #$0002, &actor_05B785.code_05B872 )
    COP [show_dialog] ( &string_05F0FC )
    RTL 
}

code_05EEF3 {
    COP [mask_input] ( #$0F40 )
    COP [solid_off_at] ( #FF, #01 )
    COP [solid_off_at] ( #01, #01 )
    COP [solid_off_at] ( #00, #02 )
    COP [set_resume] ( @code_05EE53 )
    RTL 
}

string_05EF09 `[DEF][TPL:7]Oh, it's you.[FIN][PAU:1E]Because of you my[N]mother said I can't play[N]outside anymore...[FIN]I hate being cooped up[N]inside all the time.[N][PAU:14]I'm thinking of[N]sneaking out.[END]`

string_05EF87 `[DEF][TPL:7]Oh, it's you.[N]I've got no time to[N]play, I'm studying.[FIN]My father's coming back[N]soon. By then I'll get a[N]perfect score on my test,[N]and impress him![END]`

string_05EFFF `[DEF][TPL:7]What is it?[N][DLY:9]...[DLY:0]What? You met my father?[N]Don't play games with me.[FIN]My father left my[N]mother and me a long[N]time ago. What are[N]you talking about![END]`

string_05F068 `[DEF][TPL:7]... What?[N]A letter from my father?[N][DLY:9]... Sh..[DLY:0]Show it to me.[FIN] [NAM:0] gave the [PAL:2]Letter[N][PAL:0] to Carl![FIN][DLY:9].........[DLY:0]Whew.[N]Kidnapped or not[N]he just disappeared![END]`

string_05F0FC `[DEF][TPL:7]You came back just[N]to give me the letter?[FIN]People like you are[N][PAL:3]very kind[PAL:0]. Thank you.[END]`

string_05F139 `[DEF][TPL:7]What do you want?[N]You can't just barge[N]into people's houses.[END]`

string_05F16B `[DEF][TPL:7]My mother is the Mayor's[N]receptionist. If you have[N]business, go there.[END]`

string_05F1AC `[DEF][TPL:7]Hey, wait![END]`

string_05F1B7 `[DEF][TPL:7]I didn't have any paper,[N]so I wrote on this.[N]Please give it to him![FIN] [NAM:0] takes the[PAL:2] Litho[PAL:0]!`

string_05F205 `[DEF][TPL:7]I have something for you,[FIN]but your inventory's[N]full. Please[N]rearrange it.[END]`