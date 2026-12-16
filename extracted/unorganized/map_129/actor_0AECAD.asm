---------------------------------------------

actor_0AECAD [
  actor < #00, #00, #69, #00, #01, {

  code_0AECB2:
    COP [set_interact] ( &code_0AECC7 )
    COP [yield]
    RTL 
} >
]

code_0AECB9 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0127, #08, #01, #1B, #07 )
    COP [mark_resume]
    RTL 
}

code_0AECC7 {
    COP [set_resume] ( @code_0AECB9 )
    RTL 
}