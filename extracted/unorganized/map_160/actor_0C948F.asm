?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0C948F [
  actor < #00, #00, #49, #20, #00, {

  code_0C9494:
    COP [branch_if_flag] ( #$8118, &code_0C94A8 )
    COP [branch_if_flags] ( #$1609, #$8118, &code_0C94A8 )
    COP [set_interact] ( &code_0C94C9 )
    BRA code_0C94AC
} >
]

code_0C94A8 {
    COP [set_interact] ( &code_0C94BE )
}

code_0C94AC {
    COP [wait_facing] ( &code_0C94AC )
    COP [wander_rect] ( #00, #1B, #00, #1B )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0C94AC
}

code_0C94BE {
    COP [branch_if_companions] ( #$0002, &code_0C9517 )
    COP [show_dialog] ( &string_0C951C )
    RTL 
}

code_0C94C9 {
    COP [show_dialog] ( &string_0C959B )
    COP [choice_menu] ( #$0202, &code_list_0C94D4 )
    RTL 
}

code_list_0C94D4 [
  &code_0C94DA   ;00
  &code_0C94DF   ;01
  &code_0C94DA   ;02
]

code_0C94DA {
    COP [show_dialog] ( &string_0C961C )
    RTL 
}

code_0C94DF {
    COP [claim_id] ( #67, &code_0C9512 )
    COP [set_flag] ( #$8118 )
    COP [show_dialog] ( &string_0C95FA )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_0C9504
    RTL 

  loc_0C9504:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [unmask_input] ( #$FF50 )
    COP [set_resume] ( @code_0C94A8 )
    RTL 
}

code_0C9512 {
    COP [show_dialog] ( &string_0C9630 )
    RTL 
}

code_0C9517 {
    COP [show_dialog] ( &string_0C9647 )
    RTL 
}

string_0C951C `[DEF]What?[PAU:1E] A Count's mansion?[FIN]What are you talking[N]about? This place[N]has been in ruins[N]for ten years.[FIN]Before that it was the[N]mansion of a man[N]named Polinki.[END]`

string_0C959B `[DEF]This stuff came up[N]from the ground[N]when it rained.[FIN]It's just old junk...[N]Would you like it?[N] Yes, please![N] No, I don't want it.`

string_0C95FA `[CLR]Fine.[N]Just take it.[FIN] [NAM:0] [N] got[PAL:2] Scrap B[PAL:0]!`

string_0C961C `[CLR]...OK.[N]It's just some junk.[END]`

string_0C9630 `[CLR]...Oh, oh.[N]Your inventory is full.[END]`

string_0C9647 `[DEF]Hey, a mouse.[END]`