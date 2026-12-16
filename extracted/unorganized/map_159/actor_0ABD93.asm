---------------------------------------------

actor_0ABD93 [
  actor < #00, #00, #68, #00, #00, {

  code_0ABD98:
    COP [mark_resume]
    COP [branch_if_focus_id] ( #4E, &code_0ABDA6 )
    COP [solid_on]
    COP [set_flag] ( #$011A )
    RTL 
} >
]

code_0ABDA6 {
    COP [solid_off]
    COP [set_flag] ( #$811A )
    RTL 
}