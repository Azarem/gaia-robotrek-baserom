---------------------------------------------

actor_0AEC29 [
  actor < #00, #00, #69, #00, #01, {

  code_0AEC2E:
    COP [set_interact] ( &code_0AEC43 )
    COP [yield]
    RTL 
} >
]

code_0AEC35 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0128, #08, #01, #07, #27 )
    COP [mark_resume]
    RTL 
}

code_0AEC43 {
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0AEC35 )
    RTL 
}