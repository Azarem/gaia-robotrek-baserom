---------------------------------------------

actor_0AED0D [
  actor < #00, #00, #69, #00, #01, {

  code_0AED12:
    COP [set_interact] ( &code_0AED27 )
    COP [yield]
    RTL 
} >
]

code_0AED19 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0127, #08, #01, #2A, #07 )
    COP [mark_resume]
    RTL 
}

code_0AED27 {
    COP [set_resume] ( @code_0AED19 )
    RTL 
}