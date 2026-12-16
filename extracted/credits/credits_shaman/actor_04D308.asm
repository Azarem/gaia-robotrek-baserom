---------------------------------------------

actor_04D308 [
  actor < #0E, #00, #48, #00, #00, {

  code_04D30D:
    STZ $09C0
    COP [repeat_begin] ( #$0002 )

  loc_04D314:
    COP [walk_to_y] ( #10, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D314

  loc_04D321:
    COP [walk_to_x] ( #13, #01, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D321

  loc_04D32E:
    COP [walk_to_y] ( #10, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D32E

  loc_04D33B:
    COP [walk_to_x] ( #13, #01, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D33B

  loc_04D348:
    COP [repeat_yield]

  loc_04D34A:
    COP [walk_to_y] ( #10, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D34A

  loc_04D357:
    COP [walk_to_x] ( #13, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D357

  loc_04D364:
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0040 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [spawn_render_child_flags] ( @code_04D39D, #$0800 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #00, #20 )
    COP [wait_anim_frames]
    INC $09C0
    COP [set_anim_spd] ( #00, #78 )
    COP [wait_anim_frames]

  loc_04D396:
    COP [set_anim] ( #0B )
    COP [wait_anim_done]
    BRA loc_04D396
} >
]

code_04D39D {
    LDA #$0800
    STA $06
    LDA #$2000
    STA $08
    COP [set_sprite_priority] ( #30 )
    COP [init_anim_spritemap] ( #05, @spritemap_128000 )
    COP [wait_anim_done]
    COP [destroy_self]
    RTL 
}