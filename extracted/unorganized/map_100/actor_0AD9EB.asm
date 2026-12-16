---------------------------------------------

actor_0AD9EB [
  actor < #00, #00, #68, #00, #00, {

  code_0AD9F0:
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #14, #01, #FF, &code_0ADA01 )
    COP [branch_if_at_xy_facing] ( #14, #03, #FF, &code_0ADA06 )
    RTL 
} >
]

code_0ADA01 {
    COP [set_flag] ( #$80EE )
    RTL 
}

code_0ADA06 {
    COP [set_flag] ( #$00EE )
    RTL 
}