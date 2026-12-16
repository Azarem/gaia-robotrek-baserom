?INCLUDE 'chunk_038000'

---------------------------------------------

actor_07863A [
  actor < #01, #00, #48, #00, #00, {

  code_07863F:
    COP [gate_flag_expr] ( #$1023, #$8175 )
    COP [set_flag] ( #$8000 )
    COP [encounter_gate] ( #$0000, #$C175, @code_0786A2, @code_078689 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$000A )
    COP [show_dialog] ( &string_0786C8 )
    COP [play_music_fade] ( #0D )
    COP [delay_frames] ( #$003C )

  loc_07866D:
    COP [walk_to_y] ( #08, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07866D

  loc_07867A:
    COP [set_anim_spd] ( #01, #30 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_0786D8 )
    COP [combat_result_poll] ( #08 )
    BRA loc_078697
} >
]

code_078689 {
    COP [mask_input] ( #$FF50 )
    COP [set_anim_spd] ( #01, #14 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_07874D )

  loc_078697:
    COP [combat_result_poll] ( #08 )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
}

code_0786A2 {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8000 )
    COP [set_anim_spd] ( #01, #1E )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_07876B )

  loc_0786B4:
    COP [walk_to_y] ( #18, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0786B4

  loc_0786C1:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_0786C8 `[DEF][TPL:8]Hey, kid, wait![END]`

string_0786D8 `[DEF][TPL:8]Hey, kid. Are you the son[N]of Dr.Akihabara?[N]Come with me.[FIN]The Hacker boss said to[N]take you as a hostage[N]if the Doctor doesn't[N]cooperate.[PAU:3C] Grunt!![END]`

string_07874D `[DEF][TPL:8]Sorry, but I[N]can't let you escape![END]`

string_07876B `[DEF][TPL:8]Oh [PAU:1E]great! Beaten by a kid![N]What will I tell the guys?[N]I'll never live this down![END]`