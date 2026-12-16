?BANK 06

---------------------------------------------

actor_06AC04 [
  actor < #00, #00, #69, #00, #01, {

  code_06AC09:
    COP [gate_flag] ( #$8362 )
    COP [set_interact] ( &code_06AC14 )
    COP [mark_resume]
    RTL 
} >
]

code_06AC14 {
    COP [show_dialog] ( &string_06AC19 )
    RTL 
}

string_06AC19 `[DEF] The door is closed tight.[END]`