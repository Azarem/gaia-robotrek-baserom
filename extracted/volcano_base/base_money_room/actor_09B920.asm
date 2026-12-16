---------------------------------------------

actor_09B920 [
  actor < #00, #00, #68, #00, #00, {

  code_09B925:
    COP [gate_flag] ( #$80A9 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$851D, &code_09B932 )
    RTL 
} >
]

code_09B932 {
    COP [set_flag] ( #$80A9 )
    COP [destroy_self]
    RTL 
}