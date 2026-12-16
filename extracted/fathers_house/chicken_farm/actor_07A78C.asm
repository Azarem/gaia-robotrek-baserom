---------------------------------------------

actor_07A78C [
  actor < #00, #00, #68, #00, #00, {

  code_07A791:
    COP [gate_flag] ( #$81BB )
    COP [mark_resume]
    COP [branch_if_near] ( #7F, #04, #0D, #0A, #0D, &code_07A7A1 )
    RTL 
} >
]

code_07A7A1 {
    COP [set_flag] ( #$01BC )
    COP [destroy_self]
    RTL 
}