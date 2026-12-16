---------------------------------------------

actor_0680AF [
  actor < #00, #00, #69, #80, #00, {

  code_0680B4:
    COP [set_interact] ( &code_0680BB )
    COP [mark_resume]
    RTL 
} >
]

code_0680BB {
    COP [show_dialog] ( &string_0680C0 )
    RTL 
}

string_0680C0 `[DEF][PAL:2] It's dangerous. The cave[N] is full of hazards![N][N] Public Safety Dept.[PAL:0][END]`