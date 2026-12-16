?BANK 0B

?INCLUDE 'actor_0BF904'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0BFA55 [
  actor < #00, #00, #6A, #00, #00, {

  code_0BFA5A:
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
    COP [mark_resume]
    COP [branch_if_near] ( #7F, #FE, #FE, #02, #02, &code_0BFA79 )
    RTL 
} >
]

code_0BFA79 {
    LDA #$2000
    TRB $06
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    JMP $&actor_0BF904.code_0BF92A
}