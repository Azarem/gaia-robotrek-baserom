?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_0AAC1B [
  actor < #00, #00, #69, #00, #01, {

  code_0AAC20:
    COP [set_interact] ( &code_0AAC28 )
} >
]

code_0AAC24 {
    COP [yield]
    BRA code_0AAC24
}

code_0AAC28 {
    COP [branch_if_flags] ( #$1114, #$035D, &code_0AAC36 )
    COP [queue_player_script] ( #09, #$0000 )
    RTL 
}

code_0AAC36 {
    COP [queue_player_script] ( #09, &code_0AAC3C )
    RTL 
}

code_0AAC3C {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E53F )
    COP [set_tile_at] ( #00, #$E900 )
    COP [set_flag] ( #$835D )
    COP [set_resume] ( @code_0AAC24 )
    RTL 
}