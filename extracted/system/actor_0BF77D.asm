?BANK 0B

?INCLUDE 'actor_0BF86C'
?INCLUDE 'actor_0BF904'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0BF77D [
  actor < #00, #00, #68, #00, #00, {

  code_0BF782:
    PHX 
    LDX $04
    LDA $7E3E20, X
    CMP $00
    BNE loc_0BF795
    LDA $7E3E5C, X
    CMP $02
    BEQ loc_0BF7B1

  loc_0BF795:
    LDA $7E3ED4, X
    PLX 
    CMP #$0000
    BNE code_0BF7CE
    COP [wait_flag] ( #$0001 )
    COP [delay_frames] ( #$0020 )
    PHX 
    LDX $04
    LDA #$0001
    STA $7E3ED4, X

  loc_0BF7B1:
    PLX 
    COP [branch_if_tile] ( #FC, &code_0BF7B9 )
    BRA code_0BF7CE
} >
]

code_0BF7B9 {
    COP [branch_if_tile] ( #FD, &code_0BF7CE )
    COP [mask_input] ( #$FFF0 )
    COP [set_tile_at] ( #00, #$FD00 )
    COP [queue_sfx_2] ( #10 )
    COP [unmask_input] ( #$FFF0 )
}

code_0BF7CE {
    LDA #$2000
    TRB $06
    LDA #$0200
    TSB $06
    COP [encounter_gate] ( #$0000, #$0000, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [solid_on]
    COP [branch_if_map] ( #$00B1, &actor_0BF904.code_0BF91C )
    JMP $&actor_0BF86C.code_0BF8D0
}