---------------------------------------------

actor_08C293 [
  actor < #00, #00, #68, #00, #00, {

  code_08C298:
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$8321 )
    STZ $30
    COP [screen_shake] ( #01, #01, #80, #80, #00, #F0, #80, #80, #00, #F0 )
    COP [delay_frames] ( #$0020 )
    COP [camera_scroll] ( #00, #00, #E0, #01 )
    COP [delay_frames] ( #$0030 )
    STZ $30
    COP [screen_shake] ( #01, #01, #30, #C0, #00, #F0, #70, #80, #00, #F0 )
    COP [delay_frames] ( #$01E0 )
    COP [request_map] ( #$017A, #00, #01, #27, #19 )
    COP [mark_resume]
    RTL 
} >
]