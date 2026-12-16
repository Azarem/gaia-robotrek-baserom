?INCLUDE 'chunk_018000'

---------------------------------------------

actor_07E936 [
  actor < #00, #00, #49, #80, #00, {

  code_07E93B:
    COP [gate_flag] ( #$809B )
    COP [companion_sprite_reset]
    COP [solid_on]
    COP [set_interact] ( &code_07E9F5 )

  loc_07E947:
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    BRA loc_07E947

  code_07E94E:
    COP [repeat_begin] ( #$0002 )
    COP [queue_sfx_3] ( #0C )
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0064 )
    COP [repeat_yield]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_07EA3D )

  code_07E969:
    COP [claim_id] ( #62, &code_07E9CB )
    COP [show_dialog] ( &string_07EAFC )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_07E98A
    RTL 

  loc_07E98A:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [queue_sfx_2] ( #23 )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_07EB4C )
    LDA #$0100
    TRB $06
    COP [solid_off]
    STZ $30

  loc_07E9A9:
    COP [walk_seeks] ( #00, #02, #04, #01 )
    COP [wait_anim_done]
    BRA loc_07E9A9

  loc_07E9B3:
    COP [walk_to_y] ( #04, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_07E9B3

  loc_07E9C0:
    COP [set_flag] ( #$809B )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]

code_07E9CB {
    COP [show_dialog] ( &string_07EACB )
    COP [set_interact] ( &code_07EA13 )
    COP [solid_on_at] ( #00, #02 )
    COP [solid_on_at] ( #FF, #01 )
    COP [solid_on_at] ( #01, #01 )
    COP [unmask_input] ( #$FF50 )
    LDA #$0100
    TSB $06
    COP [set_resume] ( @code_07E9EE )
    RTL 
}

code_07E9EE {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_07E9EE
}

code_07E9F5 {
    COP [branch_if_flag] ( #$809A, &code_07EA00 )
    COP [show_dialog] ( &string_07EA2E )
    RTL 
}

code_07EA00 {
    COP [show_dialog] ( &string_07EA2E )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_07E94E )
    RTL 
}

code_07EA13 {
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [solid_off_at] ( #00, #02 )
    COP [solid_off_at] ( #FF, #01 )
    COP [solid_off_at] ( #01, #01 )
    COP [set_resume] ( @code_07E969 )
    RTL 
}

string_07EA2E `[DEF][N][DLY:9]........[DLY:0][END]`

string_07EA3D `[DEF][DLY:9]...[DLY:0][PAU:1E][NAM:0]?[PAU:A] Is that you?[N]It's me, [PAL:2]Napoleon[PAL:0].[N][PAU:1E][DLY:9]...Oh,[PAU:14][DLY:0] you don't[N][PAU:A]know me yet...[FIN]... And[PAU:14] those stones?![N][PAU:14][TPL:0] gathering?[N]Hmmm...[PAU:14] Good...[NXT]`

string_07EACB `[DEF]There's something I'd like[N]to give you but...[N]Your inventory is full.[N]Please rearrange it.[END]`

string_07EAFC `[DEF]I found the [TPL:0] here,[N]and have kept it for you[N]all this time.[N][PAU:1E][NAM:0][PAU:A], take it.[FIN] [NAM:0] received [PAL:2]Stone 3[PAL:0]!`

string_07EB4C `[DEF]No way![PAU:14][N]It's going to collapse[N]soon, we've got to[N]get out of here![FIN][NAM:0][PAU:A], this way![END]`