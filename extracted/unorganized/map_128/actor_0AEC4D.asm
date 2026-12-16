---------------------------------------------

actor_0AEC4D [
  actor < #00, #00, #69, #00, #01, {

  code_0AEC52:
    COP [set_interact] ( &code_0AEC67 )
    COP [yield]
    RTL 
} >
]

code_0AEC59 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0127, #08, #01, #05, #07 )
    COP [mark_resume]
    RTL 
}

code_0AEC67 {
    COP [set_resume] ( @code_0AEC59 )
    RTL 
}