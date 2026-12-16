?BANK 06

?INCLUDE 'actor_06CEEB'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_06B09A [
  actor < #00, #00, #4A, #00, #00, {

  code_06B09F:
    COP [encounter_gate] ( #$8200, #$C17B, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [branch_if_flag] ( #$817C, &actor_06CEEB.code_06CF2E )

  loc_06B0B6:
    LDA #$2000
    TSB $06
    COP [mark_resume]
    COP [branch_if_flag] ( #$8517, &actor_06CEEB.code_06CF17 )
    RTL 
} >
]
---------------------------------------------

actor_06B0C4 [
  actor < #00, #00, #4A, #00, #00, {

  code_06B0C9:
    COP [encounter_gate] ( #$8200, #$C17C, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [branch_if_flag] ( #$817B, &actor_06CEEB.code_06CF2E )
    BRA loc_06B0B6
} >
]