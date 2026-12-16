---------------------------------------------

actor_09F2A7 [
  actor < #00, #00, #69, #00, #01, {

  code_09F2AC:
    COP [set_interact] ( &code_09F2B5 )
    COP [solid_on]
    COP [mark_resume]
    RTL 
} >
]

code_09F2B5 {
    COP [show_dialog] ( &string_09F2BA )
    RTL 
}

string_09F2BA `[DEF][N] Engine Room[N] Emergency Use Only [END]`