?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0BFA86 [
  actor < #00, #00, #48, #00, #00, {

  code_0BFA8B:
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]

  code_0BFA9E:
    COP [combat_result_poll] ( #01 )
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    LDA $0C
    CMP #$0000
    BEQ loc_0BFADC
    CMP #$0001
    BEQ loc_0BFAFA
    CMP #$0002
    BEQ loc_0BFB18
    COP [branch_if_near] ( #FF, #00, #FF, #06, #01, &code_0BFA9E )
    COP [repeat_begin] ( #$0003 )
    COP [queue_sfx_3] ( #05 )
    COP [set_flag] ( #$8001 )
    COP [set_anim_spd] ( #0B, #0C )
    COP [wait_anim_frames]
    COP [repeat_yield]
    BRA code_0BFA9E

  loc_0BFADC:
    COP [branch_if_near] ( #FF, #FF, #00, #01, #06, &code_0BFA9E )
    COP [repeat_begin] ( #$0003 )
    COP [queue_sfx_3] ( #05 )
    COP [set_flag] ( #$8001 )
    COP [set_anim_spd] ( #08, #0C )
    COP [wait_anim_frames]
    COP [repeat_yield]
    BRA code_0BFA9E

  loc_0BFAFA:
    COP [branch_if_near] ( #FF, #FF, #FA, #01, #00, &code_0BFA9E )
    COP [repeat_begin] ( #$0003 )
    COP [queue_sfx_3] ( #05 )
    COP [set_flag] ( #$8001 )
    COP [set_anim_spd] ( #09, #0C )
    COP [wait_anim_frames]
    COP [repeat_yield]
    BRA code_0BFA9E

  loc_0BFB18:
    COP [branch_if_near] ( #FF, #FA, #FF, #00, #01, &code_0BFA9E )
    COP [repeat_begin] ( #$0003 )
    COP [queue_sfx_3] ( #05 )
    COP [set_flag] ( #$8001 )
    COP [set_anim_spd] ( #0A, #0C )
    COP [wait_anim_frames]
    COP [repeat_yield]
    JMP $&code_0BFA9E
} >
]