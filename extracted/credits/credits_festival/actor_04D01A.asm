---------------------------------------------

actor_04D01A [
  actor < #00, #00, #48, #00, #00, {

  code_04D01F:
    COP [delay_frames] ( #$00B4 )

  loc_04D023:
    COP [walk_to_x] ( #07, #11, #1A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D023

  loc_04D030:
    COP [walk_to_y] ( #04, #11, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D030

  loc_04D03D:
    INC $09C0
    COP [set_anim_spd] ( #0B, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]

  loc_04D04C:
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA loc_04D04C
} >
]

actor_04D053 [
  actor < #00, #00, #48, #00, #00, {

  code_04D058:
    BRA loc_04D04C
} >
]