---------------------------------------------

actor_04DAAA [
  actor < #00, #00, #48, #20, #00, {

  loc_04DAAF:
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA loc_04DAAF
} >
]