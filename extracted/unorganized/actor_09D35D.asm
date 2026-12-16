---------------------------------------------

actor_09D35D [
  actor < #00, #00, #49, #00, #00, {

  code_09D362:
    COP [load_spritemap] ( @spritemap_12D000, #00 )
    COP [gate_flag] ( #$0119 )
    COP [solid_on]
    COP [branch_if_flag] ( #$8125, &code_09D3B6 )

  loc_09D374:
    COP [repeat_begin] ( #$0003 )

  loc_09D378:
    COP [set_anim_spd] ( #0A, #0A )
    COP [wait_anim_frames]
    COP [check_tile_left]
    LDA $30
    BNE loc_09D378
    COP [solid_on_at] ( #00, #01 )
    COP [set_anim_vy] ( #04, #01 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #00, #FF )
    COP [repeat_yield]
    COP [repeat_begin] ( #$0003 )

  loc_09D398:
    COP [set_anim_spd] ( #0A, #0A )
    COP [wait_anim_frames]
    COP [check_tile_right]
    LDA $30
    BNE loc_09D398
    COP [solid_on_at] ( #00, #FF )
    COP [set_anim_vy] ( #05, #02 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #00, #01 )
    COP [repeat_yield]
    BRA loc_09D374
} >
]

code_09D3B6 {
    COP [repeat_begin] ( #$0003 )

  loc_09D3BA:
    COP [set_anim_spd] ( #09, #0A )
    COP [wait_anim_frames]
    COP [check_tile_up]
    LDA $30
    BNE loc_09D3BA
    COP [solid_on_at] ( #FF, #00 )
    COP [set_anim_vx] ( #06, #02 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #01, #00 )
    COP [repeat_yield]
    COP [repeat_begin] ( #$0003 )

  loc_09D3DA:
    COP [set_anim_spd] ( #09, #0A )
    COP [wait_anim_frames]
    COP [check_tile_down]
    LDA $30
    BNE loc_09D3DA
    COP [solid_on_at] ( #01, #00 )
    COP [set_anim_vx] ( #07, #01 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #FF, #00 )
    COP [repeat_yield]
    BRA code_09D3B6
}