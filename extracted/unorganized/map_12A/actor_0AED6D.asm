---------------------------------------------

actor_0AED6D [
  actor < #00, #00, #69, #00, #01, {

  code_0AED72:
    COP [set_interact] ( &code_0AED95 )
    COP [mark_resume]
    RTL 
} >
]

code_0AED79 {
    COP [branch_if_flags] ( #$10F7, #$00F8, &code_0AED8F )
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0127, #08, #00, #2B, #16 )
    COP [mark_resume]
    RTL 
}

code_0AED8F {
    COP [set_flag] ( #$80F8 )
    BRA code_0AED79
}

code_0AED95 {
    COP [set_resume] ( @code_0AED79 )
    RTL 
}