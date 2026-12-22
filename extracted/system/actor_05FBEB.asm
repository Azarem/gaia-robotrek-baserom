?BANK 05

?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_05FBEB [
  actor < #00, #00, #69, #80, #00, {

  code_05FBF0:
    COP [set_interact] ( &code_05FC07 )
} >
]

code_05FBF4 {
    COP [yield]
    COP [branch_if_rel_xy_facing] ( #00, #01, #01, &code_05FBFF )
    BRA code_05FBF4
}

code_05FBFF {
    COP [spawn_child] ( #0A, #00 )
    COP [child_wait]
    BRA code_05FBF4
}

code_05FC07 {
    COP [branch_if_map] ( #$8019, &code_05FC12 )
    COP [branch_if_focus_id] ( #57, &code_05FC2D )
}

code_05FC12 {
    COP [queue_sfx_3] ( #08 )
    LDA #$0100
    TRB $06
    COP [delay_frames] ( #$000A )
    COP [show_dialog] ( &string_05FC3F )
    LDA #$0100
    TSB $06
    COP [set_resume] ( @code_05FBF4 )
    RTL 
}

code_05FC2D {
    COP [mask_input] ( #$FFF0 )
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012F, #08, #00, #04, #17 )
    COP [mark_resume]
    RTL 
}

string_05FC3F `[POS:6,6][BOX:A,6,0][SFX:0]!!CONNECT!![FIN][N]Welcome to[N][PAL:2]“Quintet Network”[PAL:0]![FIN][PAL:2] “Actraiser 2”[N] “Illusion of Gaia”[N][PAL:0]   Popular new[N]    releases![N]    Buy them![FIN][PAU:3C]*NO CARRIER*[END]`

code_05FCD2 {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E52F )
    RTL 
}