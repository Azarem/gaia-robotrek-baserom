---------------------------------------------

actor_09C066 [
  actor < #00, #00, #68, #00, #00, {

  code_09C06B:
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #0B, #14, #01, &code_09C07C )
    COP [branch_if_at_xy_facing] ( #0B, #16, #00, &code_09C081 )
    RTL 
} >
]

code_09C07C {
    COP [set_flag] ( #$819D )
    RTL 
}

code_09C081 {
    COP [set_flag] ( #$019D )
    RTL 
}