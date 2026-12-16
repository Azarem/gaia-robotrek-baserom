---------------------------------------------

actor_068945 [
  actor < #01, #00, #69, #00, #01, {

  code_06894A:
    COP [gate_flag] ( #$0024 )
    COP [set_interact] ( &code_068955 )
    COP [mark_resume]
    RTL 
} >
]

code_068955 {
    COP [branch_if_flag] ( #$8021, &code_068960 )
    COP [show_dialog] ( &string_068965 )
    RTL 
}

code_068960 {
    COP [show_dialog] ( &string_068981 )
    RTL 
}

string_068965 `[DEF] There are lots of bombs[N] in the box.[END]`

string_068981 `[DEF] The box of bombs was[N] broken. And empty!![END]`