---------------------------------------------

actor_04D10A [
  actor < #00, #00, #48, #00, #00, {

  code_04D10F:
    COP [delay_frames] ( #$00B4 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]