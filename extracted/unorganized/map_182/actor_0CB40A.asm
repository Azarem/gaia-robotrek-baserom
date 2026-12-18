?BANK 0C

?INCLUDE 'actor_0CB23A'

---------------------------------------------

actor_0CB40A [
  actor < #03, #00, #49, #00, #00, {

  code_0CB40F:
    COP [gate_flag] ( #$8141 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &actor_0CB23A.string_0CB27A )
    COP [set_flag] ( #$8001 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &actor_0CB23A.string_0CB315 )
    COP [set_flag] ( #$0001 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &actor_0CB23A.string_0CB345 )
    COP [repeat_begin] ( #$0002 )
    COP [queue_sfx_2] ( #05 )
    COP [delay_frames] ( #$001E )
    COP [repeat_yield]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &actor_0CB23A.string_0CB3C7 )
    COP [set_flag] ( #$8141 )

  loc_0CB456:
    COP [walk_to_y] ( #18, #01, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB456

  loc_0CB463:
    COP [walk_to_x] ( #1B, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB463

  loc_0CB470:
    COP [walk_to_y] ( #18, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB470

  loc_0CB47D:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]