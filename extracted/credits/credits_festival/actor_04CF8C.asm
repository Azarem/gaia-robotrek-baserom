---------------------------------------------

actor_04CF8C [
  actor < #00, #00, #48, #00, #00, {

  code_04CF91:
    COP [delay_frames] ( #$01F4 )

  loc_04CF95:
    COP [walk_to_x] ( #07, #11, #12 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04CF95

  loc_04CFA2:
    COP [walk_to_y] ( #04, #11, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04CFA2

  loc_04CFAF:
    COP [walk_to_x] ( #07, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04CFAF

  loc_04CFBC:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]