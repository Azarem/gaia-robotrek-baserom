?BANK 0B

?INCLUDE 'actor_0BF86C'
?INCLUDE 'actor_0BF904'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0BF948 [
  actor < #00, #00, #7A, #00, #00, {

  code_0BF94D:
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]

  loc_0BF960:
    COP [combat_result_poll] ( #00 )
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA loc_0BF960

  loc_0BF971:
    BRK #$00
    LSR 
    BRK #$00
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]

  loc_0BF989:
    COP [combat_result_poll] ( #08 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA loc_0BF989

  loc_0BF993:
    BRK #$00
    LSR 
    BRK #$00
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]

  loc_0BF9AB:
    COP [combat_result_poll] ( #08 )
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA loc_0BF9AB

  loc_0BF9BC:
    BRK #$00
    LSR 
    BRK #$00
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]

  loc_0BF9D4:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FE, #FE, #02, #02, &actor_0BF904.code_0BF91C )
    BRA loc_0BF9D4

  loc_0BF9E4:
    BRK #$00
    ROR 
    BRK #$00
} >
]

code_0BF9E9 {
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
    LDA #$2000
    TSB $06
    COP [mark_resume]
    COP [branch_if_near] ( #7F, #FE, #FE, #02, #02, &code_0BFA0D )
    RTL 
}

code_0BFA0D {
    LDA #$2000
    TRB $06
    COP [set_anim_spd] ( #00, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #02 )
    COP [wait_anim_frames]
    JMP $&actor_0BF86C.code_0BF884
}