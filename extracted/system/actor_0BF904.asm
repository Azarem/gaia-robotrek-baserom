?BANK 0B

?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0BF904 [
  actor < #00, #00, #4A, #00, #00, {

  code_0BF909:
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
} >
]

code_0BF91C {
    LDA $09E2
    CMP #$0008
    BCS loc_0BF937
    ASL 
    STA $20
    INC $09E2
}

code_0BF92A {
    COP [combat_result_poll] ( #08 )
    COP [chase_step]
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0BF92A

  loc_0BF937:
    COP [combat_result_poll] ( #08 )
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA loc_0BF937
}