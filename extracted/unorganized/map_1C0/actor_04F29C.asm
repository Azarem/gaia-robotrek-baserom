?INCLUDE 'factory_functions'

---------------------------------------------

actor_04F29C [
  actor < #09, #00, #48, #00, #00, {

  code_04F2A1:
    COP [mark_resume]
    LDA $09C0
    CMP #$0006
    BEQ loc_04F2AC
    RTL 

  loc_04F2AC:
    COP [set_anim] ( #29 )
    COP [wait_anim_done]
    COP [spawn_render_child] ( @factory_functions )
    COP [mark_resume]
    LDA $09C0
    CMP #$0007
    BEQ loc_04F2C1
    RTL 

  loc_04F2C1:
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]