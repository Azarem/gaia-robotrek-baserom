?INCLUDE 'chunk_08D15C'
?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_04E7C5 [
  actor < #00, #00, #60, #00, #00, {

  code_04E7CA:
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE9F )
    STX $0EF2
    STZ $30
    COP [screen_shake] ( #01, #10, #10, #F0, #10, #90, #10, #F0, #10, #90 )
    COP [delay_frames] ( #$0010 )
    COP [camera_scroll] ( #00, #00, #FB, #01 )
    COP [camera_scroll] ( #01, #0F, #00, #01 )
    COP [show_dialog] ( &string_04E835 )
    COP [camera_scroll] ( #01, #00, #E9, #01 )
    COP [camera_scroll] ( #01, #E4, #00, #01 )
    COP [show_dialog] ( &string_04E876 )
    COP [delay_frames] ( #$0020 )
    COP [camera_scroll] ( #01, #00, #12, #01 )
    COP [camera_scroll] ( #01, #08, #00, #01 )
    COP [show_dialog] ( &string_04E894 )
    COP [repeat_begin] ( #$0020 )
    JSL $@chunk_08D15C.code_08EDC4
    COP [delay_frames] ( #$0002 )
    COP [repeat_yield]
    COP [delay_frames] ( #$0078 )
    COP [request_map] ( #$0007, #01, #00, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]

string_04E835 `[POS:4,13][BOX:D,3,FF][DLY:6][SFX:0]Rococo is a small town[N]with a thriving culture.[N]A livable town.[ESC]`

string_04E876 `[CLR][DLY:6][SFX:0]People were happy to[N]live there.[ESC]`

string_04E894 `[CLR][DLY:6][SFX:0]But the peace[N]didn't last long...`