?INCLUDE 'chunk_048000'

---------------------------------------------

actor_06861D [
  actor < #00, #00, #49, #00, #00, {

  code_068622:
    COP [gate_flag_expr] ( #$1024, #$8026 )
} >
]

code_068628 {
    COP [branch_if_at_xy_facing] ( #06, #17, #01, &code_068673 )
    COP [solid_off]
    COP [set_anim_spd] ( #01, #1E )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #02, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #02, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #1E )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #01, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #02, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #02, #12 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_068628
}

code_068673 {
    COP [branch_if_at_xy_facing] ( #06, #17, #01, &code_06867F )
    COP [yield_to] ( @code_068628 )
}

code_06867F {
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06886A )
    COP [set_flag] ( #$8006 )
    COP [set_interact] ( &code_06879A )
}

code_068699 {
    COP [branch_if_at_xy_facing] ( #06, #18, #01, &code_0686AD )
    COP [wait_facing] ( &code_068699 )
    COP [solid_on]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_068699
}

code_0686AD {
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0688DA )
    COP [set_anim_spd] ( #01, #40 )
    COP [wait_anim_frames]
    COP [spawn_render_child_xy] ( @chunk_048000.code_04BEDE, #$0088, #$0130 )
    COP [queue_sfx_3] ( #13 )
    LDA #$0024
    STA $30
    COP [camera_y_shake]
    COP [queue_sfx_3] ( #13 )
    COP [set_tile_at] ( #00, #$FBFE )
    COP [queue_sfx_3] ( #13 )
    COP [delay_frames] ( #$00B4 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_06890E )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #01, #11 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$800A )
    COP [repeat_begin] ( #$0030 )
    LDA #$0002
    STA $30
    COP [camera_y_shake]
    COP [repeat_yield]
    COP [set_flag] ( #$8009 )
    COP [spawn_render_child_xy] ( @chunk_048000.code_04BEDE, #$0088, #$0130 )
    COP [delay_frames] ( #$0050 )
    COP [set_tile_at] ( #00, #$FAFD )
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd] ( #01, #78 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06879F )
    COP [solid_off]
    COP [set_anim_spd_vx] ( #07, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #02, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #1E )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #01, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #1E )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #01, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #1E )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #01, #12 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_068831 )
    COP [start_screen_effect_vy] ( #05, #01, #02, #01 )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #02, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #02, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #05, #11 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8004 )
    COP [set_flag] ( #$8340 )
    COP [destroy_self]
    RTL 
}

code_06879A {
    COP [show_dialog] ( &string_068840 )
    RTL 
}

string_06879F `[DF2][TPL:5][DLY:6]........[N][DLY:0]What's that look...[FIN]Inventions are always[N]failures. I'm annoyed[N]by those who don't[N]understand them![FIN]I don't want to cooperate[N]with you any more![N][PAU:1E]Tell the Mayor I worked[N]for that money![END]`

string_068831 `[DFT][TPL:5]Hey! Get out![END]`

string_068840 `[DEF][TPL:5]What! What![N]Are you trying to bother[N]me? Get out![END]`

string_06886A `[DF2][TPL:5]Now I will rescue[N]the children locked up[N]in the cave.[FIN][PAL:2]Dr.Einst[PAL:0] will blow up[N]the wall with a special[N]bomb he invented.[N]Everyone step back.[END]`

string_0688DA `[DF2][TPL:5]I'm going to detonate it.[N]It will be an[N]impressive scene![END]`

string_06890E `[DF2][TPL:5]It was a success! All[N]the children are safe![N]As a show of thanks...[END]`