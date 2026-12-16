?BANK 0B

?INCLUDE 'actor_0BF904'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0BFA2D [
  actor < #00, #00, #4A, #00, #00, {

  code_0BFA32:
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]

  loc_0BFA45:
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FE, #FE, #02, #02, &actor_0BF904.code_0BF91C )
    BRA loc_0BFA45
} >
]