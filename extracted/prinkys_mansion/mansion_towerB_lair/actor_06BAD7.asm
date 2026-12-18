?BANK 06

?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_06BAD7 [
  actor < #00, #00, #49, #00, #00, {

  code_06BADC:
    COP [gate_flag] ( #$817E )
    COP [branch_if_flag] ( #$8079, &code_06BBB2 )
    COP [encounter_gate] ( #$0000, #$C079, @code_06BB83, @code_06BB2A )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [branch_if_flag] ( #$807B, &code_06BB2A )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0004 )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [wait_flag] ( #$0003 )
    COP [set_anim_spd] ( #00, #1E )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_06BD79 )
    COP [set_flag] ( #$807B )
} >
]

code_06BB2A {
    COP [mark_resume]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_y_facing] ( #07, #01, &code_06BB38 )
    RTL 
}

code_06BB38 {
    COP [branch_if_pad_clear] ( #$0800, &code_06BB2A )
    COP [mask_input] ( #$FF50 )
    COP [branch_if_flag] ( #$007C, &code_06BB4E )
    COP [show_dialog] ( &string_06BCA4 )
    BRA loc_06BB52
}

code_06BB4E {
    COP [show_dialog] ( &string_06BC2D )

  loc_06BB52:
    COP [set_tile] ( #17, #0D, #F8 )
    COP [queue_sfx_2] ( #10 )
    COP [set_flag] ( #$8007 )
    COP [set_flag] ( #$807C )
    COP [repeat_begin] ( #$0014 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [combat_result_poll] ( #08 )
    LDA $0006, X
    ORA #$0201
    STA $0006, X
    COP [mark_resume]
    RTL 
}

code_06BB83 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0010 )
    COP [set_tile] ( #17, #0D, #F8 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_06BD18 )
    COP [repeat_begin] ( #$003C )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [unmask_input] ( #$FF50 )
}

code_06BBB2 {
    COP [solid_on]
    COP [set_interact] ( &code_06BBF6 )
    LDA #$0100
    TSB $08

  loc_06BBBD:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_06BBBD

  code_06BBC4:
    COP [mask_input] ( #$FF50 )
    COP [repeat_begin] ( #$003C )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [set_sprite_palette] ( #02 )
    COP [init_anim_spritemap] ( #05, @spritemap_128000 )
    COP [wait_anim_done]
    COP [set_tile] ( #17, #0D, #F9 )
    COP [queue_sfx_2] ( #10 )
    COP [set_flag] ( #$817E )
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_06BBF6 {
    COP [queue_player_script] ( #09, &code_06BBFC )
    RTL 
}

code_06BBFC {
    COP [claim_id] ( #61, &code_06BC27 )
    COP [show_dialog] ( &string_06BCDF )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_06BC1D
    RTL 

  loc_06BC1D:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [set_resume] ( @code_06BBC4 )
    RTL 
}

code_06BC27 {
    COP [show_dialog] ( &string_06BCF8 )
    BRA loc_06BBBD
}

string_06BC2D `[DEF][PAL:3]I thought you'd come.[N][PAU:1E]Are you looking for this[N]stone, too?[FIN]But,[PAU:1E] don't try to fool me[N]just because I'm a doll.[N]I can change shape[N]thanks to this stone.[END]`

string_06BCA4 `[DEF][PAL:3]Even if you ran,[N][PAU:1E]if I get your stone[N]I'll be able to[N]use more power.[END]`

string_06BCDF `[DEF] [NAM:0] received [PAL:2]Stone 2[PAL:0]![DLY:0]`

string_06BCF8 `[DEF] [NAM:0] found [PAL:2]Stone 2![N][PAL:0] but there was no room.[END]`

string_06BD18 `[DEF][PAL:3]No![N][PAU:3C]I can change form from a[N]boring doll but...[PAL:0][END]`

string_06BD45 `[DF2][TPL:8]I found it.[PAU:1E] This is it. The[N][TPL:0] is hidden[N]in this doll...[END]`

string_06BD79 `[DF2][PAL:3]Hey! Idiot.[N]It's not that simple.[FIN]The stone hidden in my[N]body has given me a [N]strange power.[N]I can't give it to you.[FIN]Stay here.[N]You can join us later.[PAL:0][END]`