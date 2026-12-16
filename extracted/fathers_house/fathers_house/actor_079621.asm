---------------------------------------------

actor_079621 [
  actor < #00, #00, #69, #80, #00, {

  code_079626:
    COP [gate_flag] ( #$004A )
    COP [set_interact] ( &code_079631 )

  loc_07962E:
    COP [mark_resume]
    RTL 
} >
]

code_079631 {
    COP [queue_player_script] ( #09, &code_079637 )
    RTL 
}

code_079637 {
    COP [show_dialog] ( &string_079641 )
    COP [set_flag] ( #$804C )
    BRA loc_07962E
}

string_079641 `[DEF] [NAM:0] found[N][PAL:2] Father's Letter[PAL:0][N] in a drawer.[N][PAU:1E] [NAM:0] read the letter.[FIN][PAL:2] [NAM:0].[N] I'm going on an[N] important trip.[N] It won't be very safe.[FIN] If I don't come back,[N][PAL:3] I want you to[N] remember what I say[N] whenever I leave.[FIN][PAL:2] When I'm not here,[N] take care of yourself.[N][N][PAU:1E]              Your father[PAL:0][END]`