---------------------------------------------

actor_0AECED [
  actor < #00, #00, #69, #00, #01, {

  code_0AECF2:
    COP [set_interact] ( &code_0AED07 )
    COP [yield]
    RTL 
} >
]

code_0AECF9 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012B, #08, #01, #27, #1A )
    COP [mark_resume]
    RTL 
}

code_0AED07 {
    COP [set_resume] ( @code_0AECF9 )
    RTL 
}