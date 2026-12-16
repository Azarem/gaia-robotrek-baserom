---------------------------------------------

actor_0AED2D [
  actor < #00, #00, #69, #00, #01, {

  code_0AED32:
    COP [set_interact] ( &code_0AED47 )
    COP [yield]
    RTL 
} >
]

code_0AED39 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012A, #08, #01, #1A, #1B )
    COP [mark_resume]
    RTL 
}

code_0AED47 {
    COP [set_resume] ( @code_0AED39 )
    RTL 
}