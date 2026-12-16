---------------------------------------------

actor_04D48A [
  actor < #00, #00, #48, #00, #00, {

  code_04D48F:
    LDA $09C0
    BNE code_04D495
    RTL 

  code_04D495:
    COP [walk_to_y] ( #0C, #01, #28 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_04D495

  loc_04D4A2:
    COP [walk_to_x] ( #0F, #01, #12 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D4A2

  loc_04D4AF:
    COP [walk_to_y] ( #0C, #01, #26 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D4AF

  loc_04D4BC:
    COP [walk_to_x] ( #0F, #01, #0A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D4BC

  loc_04D4C9:
    COP [walk_to_y] ( #0C, #01, #29 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D4C9

  loc_04D4D6:
    COP [set_anim_spd] ( #0E, #02 )
    COP [wait_anim_frames]

  loc_04D4DC:
    COP [walk_to_y] ( #0C, #01, #26 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D4DC

  loc_04D4E9:
    COP [walk_to_x] ( #0F, #01, #12 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D4E9

  loc_04D4F6:
    COP [walk_to_y] ( #0C, #01, #28 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D4F6

  loc_04D503:
    COP [walk_to_x] ( #0F, #01, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D503

  loc_04D510:
    COP [walk_to_y] ( #0C, #01, #26 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D510

  loc_04D51D:
    COP [delay_frames] ( #$0020 )
    JMP $&code_04D495
} >
]