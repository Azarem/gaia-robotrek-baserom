---------------------------------------------

actor_0CA912 [
  actor < #00, #00, #69, #00, #01, {

  code_0CA917:
    COP [set_interact] ( &code_0CA92C )
    COP [yield]
    RTL 
} >
]

code_0CA91E {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0019, #08, #01, #05, #0A )
    COP [mark_resume]
    RTL 
}

code_0CA92C {
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0CA91E )
    RTL 
}