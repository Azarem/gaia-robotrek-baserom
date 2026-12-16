---------------------------------------------

actor_0AEC8D [
  actor < #00, #00, #69, #00, #01, {

  code_0AEC92:
    COP [set_interact] ( &code_0AECA7 )
    COP [yield]
    RTL 
} >
]

code_0AEC99 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0127, #08, #01, #13, #07 )
    COP [mark_resume]
    RTL 
}

code_0AECA7 {
    COP [set_resume] ( @code_0AEC99 )
    RTL 
}