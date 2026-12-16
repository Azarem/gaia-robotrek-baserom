---------------------------------------------

actor_05ED68 [
  actor < #08, #00, #48, #00, #00, {

  code_05ED6D:
    COP [gate_flag] ( #$018C )
    COP [branch_if_flag] ( #$81BF, &code_05ED7F )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]

code_05ED7F {
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}