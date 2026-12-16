---------------------------------------------

actor_0AECCD [
  actor < #00, #00, #69, #00, #01, {

  code_0AECD2:
    COP [set_interact] ( &code_0AECE7 )
    COP [yield]
    RTL 
} >
]

code_0AECD9 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0129, #08, #01, #18, #07 )
    COP [mark_resume]
    RTL 
}

code_0AECE7 {
    COP [set_resume] ( @code_0AECD9 )
    RTL 
}