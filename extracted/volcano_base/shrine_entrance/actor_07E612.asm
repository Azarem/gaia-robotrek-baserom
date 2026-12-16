---------------------------------------------

actor_07E612 [
  actor < #00, #00, #68, #00, #00, {

  code_07E617:
    COP [gate_flag_expr] ( #$40B3, #$80B4 )
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #17, #3D, #FF, &code_07E627 )
    RTL 
} >
]

code_07E627 {
    COP [set_flag] ( #$00B3 )
    COP [set_flag] ( #$00B4 )
    COP [destroy_self]
    RTL 
}