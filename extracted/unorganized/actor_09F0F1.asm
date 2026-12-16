---------------------------------------------

actor_09F0F1 [
  actor < #00, #00, #69, #00, #01, {

  code_09F0F6:
    COP [set_interact] ( &code_09F10E )
    COP [branch_if_map] ( #$0106, &code_09F107 )
    COP [mark_resume]
    COP [gate_flag] ( #$8108 )
    RTL 
} >
]

code_09F107 {
    COP [mark_resume]
    COP [gate_flag] ( #$8353 )
    RTL 
}

code_09F10E {
    COP [show_dialog] ( &string_09F113 )
    RTL 
}

string_09F113 `[DEF] The door is closed tight.[END]`