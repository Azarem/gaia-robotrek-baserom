?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0BF754 [
  actor < #00, #00, #4A, #00, #00, {

  code_0BF759:
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]

  loc_0BF76C:
    COP [combat_result_poll] ( #08 )
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA loc_0BF76C
} >
]