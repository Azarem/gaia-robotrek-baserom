?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0BF816 [
  actor < #00, #00, #48, #00, #00, {

  code_0BF81B:
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
    LDA #$2000
    TSB $06
    COP [mark_resume]
    COP [branch_if_near] ( #7F, #FC, #FC, #04, #04, &code_0BF83F )
    RTL 
} >
]

code_0BF83F {
    LDA #$2000
    TRB $06
    COP [repeat_begin] ( #$0008 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$0200
    TSB $06

  loc_0BF85B:
    COP [combat_result_poll] ( #08 )
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA loc_0BF85B
}