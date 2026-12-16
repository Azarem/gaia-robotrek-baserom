---------------------------------------------

actor_06F69B [
  actor < #00, #00, #49, #00, #00, {

  code_06F6A0:
    COP [branch_if_at_xy_facing] ( #02, #07, #FF, &code_06F6BD )

  code_06F6A7:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_counter] ( #00, #$0001, &code_06F6C2 )
    COP [branch_x_3way] ( #$0040, &code_06F6A7, &code_06F6D1, &code_06F6D1 )
} >
]

code_06F6BD {
    COP [set_counter] ( #80, #$0001 )
}

code_06F6C2 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_x_3way] ( #$0040, &code_06F6D1, &code_06F6D1, &code_06F6A7 )
}

code_06F6D1 {
    COP [repeat_begin] ( #$000A )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [branch_if_counter] ( #00, #$0001, &code_06F6F6 )
    COP [teleport_xy_facing] ( #02, #14, #00 )
    COP [set_counter] ( #80, #$0001 )
    BRA code_06F6A7
}

code_06F6F6 {
    COP [teleport_xy_facing] ( #0F, #14, #00 )
    COP [set_counter] ( #00, #$0000 )
    BRA code_06F6A7
}