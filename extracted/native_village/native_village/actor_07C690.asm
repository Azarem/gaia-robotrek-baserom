---------------------------------------------

actor_07C690 [
  actor < #00, #00, #69, #80, #00, {

  code_07C695:
    COP [set_interact] ( &code_07C69C )
    COP [mark_resume]
    RTL 
} >
]

code_07C69C {
    COP [show_dialog] ( &string_07C6A1 )
    RTL 
}

string_07C6A1 `[DEF][N]  Elder's House[END]`