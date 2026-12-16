---------------------------------------------

actor_0A89EC [
  actor < #00, #00, #69, #00, #01, {

  code_0A89F1:
    COP [gate_flag] ( #$80FF )
    COP [set_interact] ( &code_0A89FE )
    COP [solid_on]
    COP [mark_resume]
    RTL 
} >
]

code_0A89FE {
    COP [show_dialog] ( &string_0A8A03 )
    RTL 
}

string_0A8A03 `[DEF] I've gone to get[N] medicine. Be right back.[N][N][PAL:3][SKP:24]Polon[PAL:0][END]`