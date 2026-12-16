---------------------------------------------

actor_06B06E [
  actor < #00, #00, #68, #00, #00, {

  code_06B073:
    COP [gate_flag_expr] ( #$217B, #$017C )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8517, &code_06B082 )
    RTL 
} >
]

code_06B082 {
    COP [set_tile_at] ( #00, #$F400 )
    COP [mark_resume]
    COP [branch_if_flags] ( #$217B, #$017C, &code_06B092 )
    RTL 
}

code_06B092 {
    COP [set_tile_at] ( #00, #$F500 )
    COP [destroy_self]
    RTL 
}