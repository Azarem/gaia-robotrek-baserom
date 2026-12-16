---------------------------------------------

actor_0787B0 [
  actor < #00, #00, #69, #80, #00, {

  code_0787B5:
    COP [set_interact] ( &code_0787D4 )
    COP [gate_flag] ( #$8365 )
    COP [mark_resume]
    RTL 
} >
]

code_0787C0 {
    COP [queue_sfx_3] ( #10 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #03, #1F, #17, #16 )
    COP [set_flag] ( #$8365 )
    COP [destroy_self]
    RTL 
}

code_0787D4 {
    COP [branch_if_flag] ( #$804C, &code_0787DF )
    COP [show_dialog] ( &string_0787EB )
    RTL 
}

code_0787DF {
    COP [queue_player_script] ( #09, &code_0787E5 )
    RTL 
}

code_0787E5 {
    COP [show_dialog] ( &string_078839 )
    BRA code_0787C0
}

string_0787EB `[DEF] On the stone[N][PAL:2] Akihabara Family Tomb[N][PAL:0] is carved.[FIN] [NAM:0][N] tells the stone[N] all that's happened.[END]`

string_078839 `[DEF] [NAM:0][N] inspected the[N] stone.[FIN][PAU:1E] There's a gap in the stone![END]`