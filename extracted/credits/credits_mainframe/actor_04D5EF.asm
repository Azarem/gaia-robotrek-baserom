---------------------------------------------

actor_04D5EF [
  actor < #00, #00, #48, #00, #00, {

  code_04D5F4:
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd] ( #02, #40 )
    COP [wait_anim_frames]
    COP [repeat_begin] ( #$0002 )

  loc_04D602:
    COP [walk_to_y] ( #04, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D602

  loc_04D60F:
    COP [walk_to_x] ( #07, #11, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D60F

  loc_04D61C:
    COP [walk_to_y] ( #04, #11, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D61C

  loc_04D629:
    COP [walk_to_x] ( #07, #11, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D629

  loc_04D636:
    COP [repeat_yield]

  loc_04D638:
    COP [walk_to_y] ( #04, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D638

  loc_04D645:
    COP [set_anim_vx] ( #06, #12 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    INC $09C0
    COP [set_anim_spd] ( #20, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #09, #03, #02 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
} >
]