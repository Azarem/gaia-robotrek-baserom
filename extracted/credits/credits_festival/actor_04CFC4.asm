---------------------------------------------

actor_04CFC4 [
  actor < #00, #00, #48, #00, #00, {

  code_04CFC9:
    COP [delay_frames] ( #$01F4 )

  loc_04CFCD:
    COP [walk_to_x] ( #07, #11, #12 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04CFCD

  loc_04CFDA:
    COP [walk_to_y] ( #04, #11, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04CFDA

  loc_04CFE7:
    COP [walk_to_x] ( #07, #11, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04CFE7

  loc_04CFF4:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]