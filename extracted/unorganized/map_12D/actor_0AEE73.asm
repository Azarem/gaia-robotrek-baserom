---------------------------------------------

actor_0AEE73 [
  actor < #00, #00, #69, #00, #01, {

  code_0AEE78:
    COP [set_interact] ( &code_0AEE9B )
    COP [yield]
    RTL 
} >
]

code_0AEE7F {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012E, #08, #01, #07, #0B )
    COP [mark_resume]
    RTL 
}

code_0AEE8D {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012E, #08, #01, #07, #07 )
    COP [mark_resume]
    RTL 
}

code_0AEE9B {
    COP [branch_if_flag] ( #$80F1, &code_0AEEA7 )
    COP [set_resume] ( @code_0AEE7F )
    RTL 
}

code_0AEEA7 {
    COP [set_resume] ( @code_0AEE8D )
    RTL 
}