---------------------------------------------

actor_0AED4D [
  actor < #00, #00, #69, #00, #01, {

  code_0AED52:
    COP [set_interact] ( &code_0AED67 )
    COP [yield]
    RTL 
} >
]

code_0AED59 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012B, #08, #01, #23, #07 )
    COP [mark_resume]
    RTL 
}

code_0AED67 {
    COP [set_resume] ( @code_0AED59 )
    RTL 
}