---------------------------------------------

actor_09F04C [
  actor < #09, #00, #49, #00, #00, {

  code_09F051:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_09F05A )
    RTL 
} >
]

code_09F05A {
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    COP [set_anim] ( #0B )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}