?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_04E98C [
  actor < #00, #00, #60, #00, #00, {

  code_04E991:
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE9F )
    STX $0EF2
    COP [delay_frames] ( #$0014 )
    COP [show_dialog] ( &string_04E9DC )
    COP [delay_frames] ( #$00C8 )
    COP [show_dialog] ( &string_04E9F9 )
    COP [camera_scroll] ( #00, #10, #00, #07 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_04E9FB )
    COP [delay_frames] ( #$00C8 )
    COP [show_dialog] ( &string_04E9F9 )
    COP [camera_scroll] ( #01, #10, #00, #07 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_04EA14 )
    COP [delay_frames] ( #$00C8 )
    COP [request_map] ( #$0008, #01, #00, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]

string_04E9DC `[POS:6,F][BOX:C,3,FF][DLY:1][SFX:0][N]   ...Robbing...[ESC]`

string_04E9F9 `[CLR][ESC]`

string_04E9FB `[CLR][DLY:1][SFX:0][N]  ...Destroying...[ESC]`

string_04EA14 `[CLR][DLY:1][SFX:0][N]  ...Disrupting...`