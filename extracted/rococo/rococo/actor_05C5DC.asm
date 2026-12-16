---------------------------------------------

actor_05C5DC [
  actor < #00, #00, #69, #00, #01, {

  code_05C5E1:
    COP [set_interact] ( &code_05C5E8 )

  code_05C5E5:
    COP [mark_resume]
    RTL 
} >
]

code_05C5E8 {
    COP [branch_if_flags] ( #$1169, #$00BE, &code_05C610 )
    COP [queue_player_script] ( #01, &code_05C5F6 )
    RTL 
}

code_05C5F6 {
    LDA #$0100
    TRB $06
    COP [queue_sfx_3] ( #08 )
    COP [delay_frames] ( #$0020 )
    COP [set_tile_at] ( #00, #$FD00 )
    COP [queue_sfx_3] ( #10 )
    COP [set_resume] ( @code_05C5E5 )
    RTL 
}

code_05C610 {
    COP [show_dialog] ( &string_05C615 )
    RTL 
}

string_05C615 `[DEF][PAL:2][N] On vacation in South Isle[N][N]                   Stella[PAL:0][END]`