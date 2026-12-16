---------------------------------------------

actor_04E365 [
  actor < #02, #00, #48, #00, #20, {

  code_04E36A:
    STZ $09C6

  loc_04E36D:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    LDA $09C6
    BEQ loc_04E36D
    COP [set_anim_spd_vxy] ( #02, #50, #11, #15 )
    COP [wait_anim_frames]
    COP [request_map] ( #$0176, #01, #01, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]