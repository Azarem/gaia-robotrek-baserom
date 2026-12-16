---------------------------------------------

actor_0AEDBB [
  actor < #00, #00, #69, #00, #01, {

  code_0AEDC0:
    COP [set_interact] ( &code_0AEDD5 )
    COP [yield]
    RTL 
} >
]

code_0AEDC7 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012B, #08, #01, #2B, #07 )
    COP [mark_resume]
    RTL 
}

code_0AEDD5 {
    COP [set_resume] ( @code_0AEDC7 )
    RTL 
}