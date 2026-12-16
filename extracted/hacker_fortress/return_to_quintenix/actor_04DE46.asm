?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_04DE46 [
  actor < #00, #00, #60, #00, #00, {

  code_04DE4B:
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE9F )
    STX $0EF2
    COP [delay_frames] ( #$0010 )
    COP [camera_scroll] ( #00, #00, #20, #01 )
    COP [mark_resume]
    RTL 
} >
]