---------------------------------------------

actor_068105 [
  actor < #00, #00, #69, #80, #00, {

  code_06810A:
    COP [set_interact] ( &code_068111 )
    COP [mark_resume]
    RTL 
} >
]

code_068111 {
    COP [show_dialog] ( &string_068116 )
    RTL 
}

string_068116 `[DEF][PAL:2] Danger! Cracks in[N] the ground! No Entry![N]       Rococo[N]  Anti-Fissure Committee[PAL:0][END]`