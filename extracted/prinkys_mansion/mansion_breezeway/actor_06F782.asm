---------------------------------------------

actor_06F782 [
  actor < #00, #00, #49, #00, #00, {

  code_06F787:
    COP [set_sprite_priority] ( #30 )

  code_06F78A:
    COP [repeat_begin] ( #$0008 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06

  code_06F7A1:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_x_3way] ( #$0060, &code_06F7A1, &code_06F7B0, &code_06F7A1 )
} >
]

code_06F7B0 {
    COP [repeat_begin] ( #$0008 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TSB $06

  code_06F7C7:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_x_3way] ( #$0060, &code_06F78A, &code_06F7C7, &code_06F78A )
}