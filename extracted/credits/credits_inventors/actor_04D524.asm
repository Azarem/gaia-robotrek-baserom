---------------------------------------------

actor_04D524 [
  actor < #00, #00, #48, #00, #00, {

  code_04D529:
    COP [set_anim_spd] ( #15, #08 )
    COP [wait_anim_frames]
    COP [spawn_effect] ( #14, #25, #1C, #2A, #90 )
    COP [spawn_render_child_flags] ( @code_04D562, #$2800 )
    COP [repeat_begin] ( #$000A )
    COP [set_anim_spd] ( #13, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #10, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #12, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #11, #04 )
    COP [wait_anim_frames]
    COP [repeat_yield]

  loc_04D55B:
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA loc_04D55B
} >
]

code_04D562 {
    COP [delay_frames] ( #$0064 )
    LDA #$0001
    STA $30
    COP [camera_scroll_await] ( #$FFFF, #01, #01, #80, #80, #50, #50 )
    COP [delay_frames] ( #$003C )
    STZ $30
    COP [screen_shake] ( #01, #01, #10, #F0, #10, #90, #70, #80, #50, #50 )
    COP [destroy_self]
    RTL 
}