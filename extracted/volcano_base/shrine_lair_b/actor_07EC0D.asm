?INCLUDE 'chunk_048000'

---------------------------------------------

actor_07EC0D [
  actor < #00, #00, #49, #00, #00, {

  code_07EC12:
    COP [gate_flag_expr] ( #$109C, #$8366 )
    COP [solid_on]
    COP [set_interact] ( &code_07EC89 )

  code_07EC1E:
    COP [wait_facing] ( &code_07EC1E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$0001, &code_07EC1E )
    COP [branch_if_in_rect] ( #7F, #$0502, #$0D0C, &code_07EC38 )
    BRA code_07EC1E
} >
]

code_07EC38 {
    COP [mask_input] ( #$FF50 )
    COP [solid_off]
    COP [repeat_begin] ( #$0003 )
    COP [set_anim_spd_vy] ( #05, #01, #02 )
    COP [wait_anim_frames]
    COP [queue_sfx_2] ( #1F )
    LDA #$0010
    STA $30
    COP [camera_y_shake]
    COP [set_anim_spd_vy] ( #00, #10, #01 )
    COP [wait_anim_frames]
    COP [repeat_yield]
    COP [spawn_render_child_xy] ( @chunk_048000.code_04BEDE, #$0078, #$0030 )
    COP [set_tile] ( #07, #02, #E7 )
    COP [set_flag] ( #$8366 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_07ECB7 )
    COP [unmask_input] ( #$FF50 )
    COP [set_anim_spd_vy] ( #05, #02, #02 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}

code_07EC89 {
    COP [show_dialog] ( &string_07EC92 )
    COP [set_flag] ( #$8001 )
    RTL 
}

string_07EC92 `[DEF]I'll have to break down[N]this wall. Stand back![END]`

string_07ECB7 `[DEF]...I.. I did it...[N]Let's... let's go.[END]`