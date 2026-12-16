---------------------------------------------

actor_07DFEC [
  actor < #00, #00, #68, #00, #00, {

  code_07DFF1:
    COP [mask_input] ( #$FFF0 )
    COP [delay_frames] ( #$001E )
    COP [queue_sfx_3] ( #0B )
    COP [start_screen_effect_vy] ( #00, #00, #40, #07 )
    COP [mark_resume]
    RTL 
} >
]