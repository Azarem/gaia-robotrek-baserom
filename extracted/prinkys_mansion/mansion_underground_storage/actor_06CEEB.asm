?BANK 06

?INCLUDE 'chunk_038000'

---------------------------------------------

actor_06CEA3 [
  actor < #00, #00, #4A, #00, #00, {

  code_06CEA8:
    COP [encounter_gate] ( #$0075, #$C177, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    BRA loc_06CF03
} >
]
---------------------------------------------

actor_06CEBB [
  actor < #00, #00, #4A, #00, #00, {

  code_06CEC0:
    COP [encounter_gate] ( #$0075, #$C178, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    BRA loc_06CF03
} >
]
---------------------------------------------

actor_06CED3 [
  actor < #00, #00, #4A, #00, #00, {

  code_06CED8:
    COP [encounter_gate] ( #$0077, #$C179, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    BRA loc_06CF03
} >
]
---------------------------------------------

actor_06CEEB [
  actor < #00, #00, #4A, #00, #00, {

  code_06CEF0:
    COP [encounter_gate] ( #$0075, #$C17A, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    BRA loc_06CF03

  loc_06CF03:
    COP [branch_if_flag] ( #$8070, &code_06CF2E )
    LDA #$2000
    TSB $06
    COP [mark_resume]
    COP [branch_if_flag] ( #$8070, &code_06CF17 )
    RTL 
} >
]

code_06CF17 {
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
}

code_06CF2E {
    COP [solid_on]
    COP [set_anim_spd] ( #04, #03 )
    COP [wait_anim_frames]
    LDA $09E2
    CMP #$0008
    BCS loc_06CF51
    ASL 
    STA $20
    INC $09E2

  loc_06CF44:
    COP [combat_result_poll] ( #08 )
    COP [chase_step]
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA loc_06CF44

  loc_06CF51:
    COP [combat_result_poll] ( #08 )
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA loc_06CF51
}