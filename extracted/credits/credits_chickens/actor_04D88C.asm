---------------------------------------------

actor_04D88C [
  actor < #00, #00, #48, #20, #00, {

  code_04D891:
    COP [mark_resume]
    LDA $09C0
    CMP #$0003
    BEQ loc_04D89C
    RTL 

  loc_04D89C:
    COP [set_anim_spd] ( #08, #04 )
    COP [wait_anim_frames]

  loc_04D8A2:
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA loc_04D8A2
} >
]