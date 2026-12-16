---------------------------------------------

actor_099AE9 [
  actor < #00, #00, #49, #80, #00, {

  code_099AEE:
    COP [gate_flag] ( #$8094 )
    COP [solid_on]
    COP [set_interact] ( &code_099B05 )

  code_099AF8:
    COP [mark_resume]
    COP [wait_facing] ( &code_099AF8 )
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_099AF8
} >
]

code_099B05 {
    COP [show_dialog] ( &string_099B0A )
    RTL 
}

string_099B0A `[DEF]I'm going to do research[N]on rebuilding humans,[N]but the new Chief has been[N]building strange machines.[FIN][N]... Oh, I've already[N]said too much.[END]`