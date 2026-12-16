?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_04E706 [
  actor < #00, #00, #60, #00, #00, {

  code_04E70B:
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE9F )
    STX $0EF2
    COP [delay_frames] ( #$0010 )
    COP [camera_scroll] ( #00, #E0, #00, #11 )
    COP [show_dialog] ( &string_04E740 )
    COP [delay_frames] ( #$012C )
    COP [show_dialog] ( &string_04E755 )
    COP [delay_frames] ( #$012C )
    COP [show_dialog] ( &string_04E77A )
    COP [delay_frames] ( #$012C )
    COP [request_map] ( #$0036, #01, #00, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]

string_04E740 `[POS:4,13][BOX:D,3,FF][DLY:6][SFX:0] Space...[ESC]`

string_04E755 `[CLR][DLY:6][SFX:0] Many forms of life[N] exist there.[ESC]`

string_04E77A `[CLR][DLY:6][SFX:0]Somewhere in space lies[N]a planet called Quintenix[N]and a town called Rococo.`