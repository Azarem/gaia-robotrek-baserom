?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_038000'
?INCLUDE 'chunk_048000'

---------------------------------------------

actor_06A5B3 [
  actor < #00, #00, #49, #00, #00, {

  code_06A5B8:
    COP [encounter_gate] ( #$0000, #$C039, @code_06A61B, @code_06A5FC )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
    COP [mask_input] ( #$FF50 )

  loc_06A5CF:
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_06A5DC )
    BRA loc_06A5CF
} >
]

code_06A5DC {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_06A6B3 )

  loc_06A5E9:
    COP [delay_frames] ( #$001E )
    COP [combat_result_poll] ( #08 )
    LDA $0006, X
    ORA #$0201
    STA $0006, X
    COP [mark_resume]
    RTL 
}

code_06A5FC {
    COP [solid_on_at] ( #00, #03 )
    COP [solid_on_at] ( #01, #04 )
    COP [solid_on_at] ( #FF, #04 )

  loc_06A608:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_pad] ( #$0B00, &code_06A615 )
    BRA loc_06A608
}

code_06A615 {
    COP [show_dialog] ( &string_06A744 )
    BRA loc_06A5E9
}

code_06A61B {
    COP [start_screen_effect] ( #01, #01, #01 )
    COP [delay_frames] ( #$001E )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [spawn_render_child_flags] ( @chunk_048000.code_04BEDE, #$0800 )
    COP [queue_sfx_3] ( #13 )
    COP [repeat_begin] ( #$0010 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [mark_resume]
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8002, &code_06A653 )
    RTL 
}

code_06A653 {
    COP [solid_off]
    COP [set_anim] ( #0B )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06A797 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_06A676
    RTL 

  loc_06A676:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [add_gp] ( #$1000 )
    COP [show_dialog] ( &string_06A7B2 )
    COP [set_anim_spd_vx] ( #0E, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #0E, #04, #01 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_06A7D6 )
    COP [start_screen_effect_vy] ( #05, #01, #02, #02 )
    COP [delay_frames] ( #$0020 )
    COP [set_anim_spd_vx] ( #0D, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #0D, #03, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8005 )
    COP [destroy_self]
    RTL 
}

string_06A6B3 `[DEF][PAL:2]Meta Crab:[N][PAL:0]How about it?[N]Are you with me?[FIN]I had an awful time[N]because of you guys[N]coming in here and[N]rummaging around![FIN]You're interrupting[N]an important job![N]I'll punish you![END]`

string_06A744 `[DEF][PAL:2]Meta Crab:[N][PAL:0]You should've gone. You[N]haven't given up? I'll[N]teach you another lesson![END]`

string_06A797 `[DEF] [NAM:0] received [PAL:2]1000 GP[PAL:0]!`

string_06A7B2 `[DEF]I'm getting out of here![N]Watch your step![END]`

string_06A7D6 `[DEF]Oh![N]Excuse me a minute.[END]`