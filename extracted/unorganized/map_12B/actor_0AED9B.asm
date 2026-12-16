---------------------------------------------

actor_0AED9B [
  actor < #00, #00, #69, #00, #01, {

  code_0AEDA0:
    COP [set_interact] ( &code_0AEDB5 )
    COP [yield]
    RTL 
} >
]

code_0AEDA7 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012C, #08, #01, #04, #07 )
    COP [mark_resume]
    RTL 
}

code_0AEDB5 {
    COP [set_resume] ( @code_0AEDA7 )
    RTL 
}