---------------------------------------------

actor_0AEDDB [
  actor < #00, #00, #69, #00, #01, {

  code_0AEDE0:
    COP [set_interact] ( &code_0AEDF5 )
    COP [yield]
    RTL 
} >
]

code_0AEDE7 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0127, #08, #01, #1E, #11 )
    COP [mark_resume]
    RTL 
}

code_0AEDF5 {
    COP [set_resume] ( @code_0AEDE7 )
    RTL 
}