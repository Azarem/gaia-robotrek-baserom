---------------------------------------------

actor_0AEDFB [
  actor < #00, #00, #69, #00, #01, {

  code_0AEE00:
    COP [set_interact] ( &code_0AEE2D )

  loc_0AEE04:
    COP [yield]
    COP [branch_if_at_xy_facing] ( #2B, #1A, #FF, &code_0AEE0F )
    BRA loc_0AEE04
} >
]

code_0AEE0F {
    COP [branch_if_flags] ( #$10F8, #$00F9, &code_0AEE19 )
    BRA loc_0AEE04
}

code_0AEE19 {
    COP [set_flag] ( #$80F9 )
    BRA loc_0AEE04

  code_0AEE1F:
    COP [queue_sfx_3] ( #27 )
    COP [request_map] ( #$012C, #08, #01, #0B, #14 )
    COP [mark_resume]
    RTL 
}

code_0AEE2D {
    COP [set_resume] ( @code_0AEE1F )
    RTL 
}