---------------------------------------------

actor_0AEE33 [
  actor < #00, #00, #69, #00, #01, {

  code_0AEE38:
    COP [set_interact] ( &code_0AEE4D )
    COP [yield]
    RTL 
} >
]

code_0AEE3F {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012D, #08, #01, #18, #27 )
    COP [mark_resume]
    RTL 
}

code_0AEE4D {
    COP [set_resume] ( @code_0AEE3F )
    RTL 
}