?BANK 0C

?INCLUDE 'chunk_038000'
?INCLUDE 'chunk_048000'

---------------------------------------------

actor_0CC4DD [
  actor < #06, #00, #49, #00, #01, {

  code_0CC4E2:
    COP [encounter_gate] ( #$0000, #$C15A, @code_0CC507, @code_0CC4F3 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
} >
]

code_0CC4F3 {
    COP [apply_flag_reset] ( #$0370 )
    COP [solid_on]
    COP [set_interact] ( &code_0CC561 )

  loc_0CC4FD:
    COP [combat_result_poll] ( #08 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA loc_0CC4FD
}

code_0CC507 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0CC640 )
    COP [repeat_begin] ( #$0014 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [spawn_render_child] ( @code_0CC559 )
    COP [repeat_begin] ( #$000A )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    STZ $30
    COP [redraw_tile_rows] ( #30, #02, #03, #10, #06, #04 )
    COP [set_flag] ( #$837A )
    COP [set_flag] ( #$8370 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_0CC559 {
    COP [gosub_far] ( @chunk_048000.code_04BF4D )
    COP [destroy_self]
    RTL 
}

code_0CC561 {
    COP [show_dialog] ( &string_0CC56D )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
}

string_0CC56D `[DEF]We meet again.[N]Dr.G increased my[N]memory and gave me a[N]Power Up.[FIN]...What?[N]The [PAL:2]No-Run program[PAL:0]?[N]Yes, I have one.[FIN]That's not so easy.[N]If you want it, you'll[N]have to beat me.[FIN]The day has come to[N]test the Speed Chip[N]and the Speed[N]Management Program.[END]`

string_0CC640 `[DEF][DLY:6]...Bagu bagu ...[N]I can't manage... Bagu.[END]`