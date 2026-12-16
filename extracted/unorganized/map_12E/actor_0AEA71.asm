?BANK 0A

?INCLUDE 'chunk_038000'
?INCLUDE 'chunk_048000'

---------------------------------------------

actor_0AEA71 [
  actor < #06, #00, #49, #00, #01, {

  code_0AEA76:
    COP [encounter_gate] ( #$0000, #$C0F1, @code_0AEA97, @code_0AEA87 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
} >
]

code_0AEA87 {
    COP [solid_on]
}

code_0AEA89 {
    COP [set_interact] ( &code_0AEAF4 )

  loc_0AEA8D:
    COP [combat_result_poll] ( #08 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA loc_0AEA8D
}

code_0AEA97 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0AEBDC )
    COP [queue_sfx_2] ( #0C )
    COP [repeat_begin] ( #$0014 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [spawn_render_child] ( @code_0AEAEC )
    COP [repeat_begin] ( #$000A )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    STZ $30
    COP [redraw_tile_rows] ( #30, #02, #03, #10, #06, #04 )
    COP [set_flag] ( #$8370 )
    COP [set_flag] ( #$8385 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_0AEAEC {
    COP [gosub_far] ( @chunk_048000.code_04BF4D )
    COP [destroy_self]
    RTL 
}

code_0AEAF4 {
    COP [show_dialog] ( &string_0AEB00 )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
}

string_0AEB00 `[DEF]Who are you? I'm the[N]electronic guard who[N]protects this cyberspace.[N]My name is Bugbug.[FIN]What? Return the people's[N]memory that I ate?[N]We'll have to negotiate.[N]Human memory tastes good.[FIN]By the way, I'm hungry[N]now. Let me taste your[N]memory, too.[END]`

string_0AEBDC `[DEF][DLY:6]If I'd had a faster[N]management routine,[N]I could have won...[N][PAU:3C]Bug bug bug.....[DLY:0][END]`