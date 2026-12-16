---------------------------------------------

actor_0CCD3C [
  actor < #00, #00, #68, #00, #00, {

  code_0CCD41:
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0CCD51 )
} >
]

string_0CCD51 `[DFT][PAL:2]I don't know what they[N]taught you on Choco,[N]but you haven't got[N]a chance.[FIN][N]You don't care about[N]your important friends??[PAL:0][END]`