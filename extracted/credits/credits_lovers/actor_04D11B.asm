---------------------------------------------

actor_04D11B [
  actor < #00, #00, #48, #00, #00, {

  code_04D120:
    COP [delay_frames] ( #$00C8 )
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]