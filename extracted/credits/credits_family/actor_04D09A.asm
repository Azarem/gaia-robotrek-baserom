---------------------------------------------

actor_04D09A [
  actor < #01, #00, #48, #00, #00, {

  loc_04D09F:
    COP [walk_to_y] ( #08, #01, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D09F

  loc_04D0AC:
    COP [set_anim_spd] ( #01, #31 )
    COP [wait_anim_frames]
    COP [solid_off]
    STZ $30

  loc_04D0B6:
    COP [walk_seeks] ( #01, #03, #08, #01 )
    COP [wait_anim_done]
    BRA loc_04D0B6

  loc_04D0C0:
    COP [walk_to_x] ( #0B, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D0C0

  loc_04D0CD:
    COP [set_anim_spd] ( #02, #31 )
    COP [wait_anim_frames]
    COP [solid_off]
    STZ $30

  loc_04D0D7:
    COP [walk_seeks] ( #02, #01, #08, #01 )
    COP [wait_anim_done]
    BRA loc_04D0D7

  loc_04D0E1:
    COP [walk_to_x] ( #0B, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D0E1

  loc_04D0EE:
    COP [walk_to_y] ( #08, #01, #1A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D0EE

  loc_04D0FB:
    COP [walk_to_x] ( #0B, #01, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D0FB

  loc_04D108:
    BRA loc_04D09F
} >
]