?INCLUDE 'factory_functions'

---------------------------------------------

actor_04F2C9 [
  actor < #09, #00, #48, #00, #00, {

  code_04F2CE:
    COP [mark_resume]
    LDA $09C0
    CMP #$0007
    BEQ loc_04F2D9
    RTL 

  loc_04F2D9:
    COP [set_anim] ( #29 )
    COP [wait_anim_done]
    COP [spawn_render_child] ( @factory_functions.code_04F2FF )
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    INC $09C0
    COP [mark_resume]
    RTL 
} >
]