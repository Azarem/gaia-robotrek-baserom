?BANK 08

?INCLUDE 'actor_089B53'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_088382 [
  actor < #00, #00, #49, #00, #00, {

  code_088387:
    COP [encounter_gate] ( #$0000, #$C34D, @code_0883AE, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
    COP [set_interact] ( &code_0883E1 )

  code_08839E:
    COP [mark_resume]
    COP [combat_result_poll] ( #08 )
    COP [wait_facing] ( &code_08839E )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08839E
} >
]

code_0883AE {
    COP [solid_on]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [init_anim_spritemap] ( #05, @spritemap_128000 )
    COP [wait_anim_done]
    COP [queue_sfx_2] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #01, #1F, #07, #02 )
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_0883E1 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_088400 )
    COP [set_interact] ( &code_0883F0 )
    RTL 
}

code_0883F0 {
    COP [show_dialog] ( &string_08843A )
    LDA $0006, X
    ORA #$0201
    STA $0006, X
    COP [mark_resume]
    RTL 
}

string_088400 `[DEF]I told you to[N]behave yourself![N]We may not look tough,[N]but when we get mad...[END]`

string_08843A `[DEF]Grrr... [PAU:1E]Now I'm mad![N]You're an awful kid![N]I will punish you, I don't![N]Care if you cry!![END]`