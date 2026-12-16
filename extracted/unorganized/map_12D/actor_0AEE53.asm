---------------------------------------------

actor_0AEE53 [
  actor < #00, #00, #69, #00, #01, {

  code_0AEE58:
    COP [set_interact] ( &code_0AEE6D )
    COP [yield]
    RTL 
} >
]

code_0AEE5F {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0127, #08, #01, #0A, #16 )
    COP [mark_resume]
    RTL 
}

code_0AEE6D {
    COP [set_resume] ( @code_0AEE5F )
    RTL 
}