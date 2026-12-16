---------------------------------------------

actor_0AC625 [
  actor < #00, #00, #69, #00, #01, {

  code_0AC62A:
    COP [branch_if_flag] ( #$80E6, &code_0AC637 )
    COP [set_interact] ( &code_0AC63F )
    COP [mark_resume]
    RTL 
} >
]

code_0AC637 {
    COP [set_tile_at] ( #00, #$F900 )
    COP [destroy_self]
    RTL 
}

code_0AC63F {
    COP [show_dialog] ( &string_0AC644 )
    RTL 
}

string_0AC644 `[DEF][N] Locked from the inside.[END]`