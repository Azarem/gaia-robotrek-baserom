---------------------------------------------

actor_0AEEAD [
  actor < #00, #00, #69, #00, #01, {

  code_0AEEB2:
    COP [set_interact] ( &code_0AEEC7 )
    COP [yield]
    RTL 
} >
]

code_0AEEB9 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012D, #08, #01, #04, #27 )
    COP [mark_resume]
    RTL 
}

code_0AEEC7 {
    COP [set_resume] ( @code_0AEEB9 )
    RTL 
}