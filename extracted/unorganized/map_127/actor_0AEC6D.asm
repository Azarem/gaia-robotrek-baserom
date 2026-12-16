---------------------------------------------

actor_0AEC6D [
  actor < #00, #00, #69, #00, #01, {

  code_0AEC72:
    COP [set_interact] ( &code_0AEC87 )
    COP [yield]
    RTL 
} >
]

code_0AEC79 {
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$0129, #08, #01, #04, #07 )
    COP [mark_resume]
    RTL 
}

code_0AEC87 {
    COP [set_resume] ( @code_0AEC79 )
    RTL 
}