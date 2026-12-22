?BANK 0B

?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0BF86C [
  actor < #00, #00, #4A, #00, #00, {

  code_0BF871:
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
} >
]

code_0BF884 {
    COP [combat_result_poll] ( #08 )
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    LDA $0C
    CMP #$0000
    BEQ loc_0BF8AF
    CMP #$0001
    BEQ loc_0BF8BA
    CMP #$0002
    BEQ loc_0BF8C5
    COP [branch_if_near] ( #7F, #00, #FE, #05, #02, &code_0BF8D0 )
    BRA code_0BF884

  loc_0BF8AF:
    COP [branch_if_near] ( #7F, #FE, #00, #02, #05, &code_0BF8D0 )
    BRA code_0BF884

  loc_0BF8BA:
    COP [branch_if_near] ( #7F, #FE, #FB, #02, #00, &code_0BF8D0 )
    BRA code_0BF884

  loc_0BF8C5:
    COP [branch_if_near] ( #7F, #FB, #FE, #00, #02, &code_0BF8D0 )
    BRA code_0BF884
}

code_0BF8D0 {
    LDA $09E2
    CMP #$0008
    BCS loc_0BF8F5
    ASL 
    STA $20
    INC $09E2
    LDA $7F101A, X
    AND #$0003
    BEQ loc_0BF8ED
    CMP #$0003
    BEQ loc_0BF8EE
    INC 

  loc_0BF8ED:
    INC 

  loc_0BF8EE:
    ORA #$0008
    STA $7F101A, X

  loc_0BF8F5:
    COP [combat_result_poll] ( #08 )
    COP [chase_step_anim] ( #08, #00 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA loc_0BF8F5
}