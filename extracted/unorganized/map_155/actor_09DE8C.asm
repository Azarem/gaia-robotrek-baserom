?INCLUDE 'actor_09D4D6'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_09DE8C [
  actor < #00, #00, #48, #00, #00, {

  code_09DE91:
    COP [encounter_gate] ( #$0000, #$C11B, @code_09DF27, @code_09DEEE )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [companion_sprite_reset]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_09DF55 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_companions] ( #$0002, &code_09DECA )
    COP [show_dialog] ( &string_09E051 )
    BRA loc_09DECE
} >
]

code_09DECA {
    COP [show_dialog] ( &string_09E09B )

  loc_09DECE:
    COP [combat_result_poll] ( #08 )

  loc_09DED1:
    COP [walk_to_y] ( #08, #01, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09DED1

  loc_09DEDE:
    LDA $0006, X
    ORA #$0201
    STA $0006, X
    COP [unmask_input] ( #$FF50 )
    COP [mark_resume]
    RTL 
}

code_09DEEE {
    COP [mask_input] ( #$FF50 )
    COP [solid_on]
    COP [solid_on_at] ( #01, #01 )
    COP [solid_on_at] ( #FF, #01 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &actor_09D4D6.string_09D6D3 )
    COP [unmask_input] ( #$FF50 )

  loc_09DF0D:
    COP [mark_resume]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_pad] ( #$0B00, &code_09DF1C )
    BRA loc_09DF0D
}

code_09DF1C {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &actor_09D4D6.string_09D6F5 )
    BRA loc_09DECE
}

code_09DF27 {
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_09E0D9 )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [init_anim_spritemap] ( #05, @spritemap_128000 )
    COP [wait_anim_done]
    COP [destroy_self]
    RTL 
}

string_09DF55 `[DEF][TPL:8]I'm stunned! A tough [TPL:1A].[N]I hurt you so much[N]but you're still moving?[FIN][TPL:C]...Of course.[FIN]I was made by Rask[N]and Gateau, [TPL:1A]...[N][PAU:1E]I'm hard to destroy.[FIN][TPL:8]This [PAL:2]Gateau[PAL:0][N]asked me to kill you,[N]but I'll help you.[FIN][TPL:C]Gateau!?[N][PAU:28]... First...[FIN][TPL:8]I have to finish you off[N]before I go, or Rose[N]will get hysterical.[END]`

string_09E051 `[DEF][TPL:8]What? Who!?[N][PAU:28]Oh, Eavesdropper![N]I remember what you did![FIN]I will win this time.[N]Prepare yourself![END]`

string_09E09B `[DEF][TPL:8]What? Who!?[N][PAU:1E]This mouse...[FIN]I'm not in a good[N]mood! I'll finish[N]you first![END]`

string_09E0D9 `[DEF][TPL:8][DLY:4]I... I just wanted to walk[N]hand in hand with a girl![DLY:0][END]`