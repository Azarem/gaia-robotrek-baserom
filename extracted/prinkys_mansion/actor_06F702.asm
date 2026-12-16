---------------------------------------------

actor_06F702 [
  actor < #00, #00, #49, #00, #00, {

  code_06F707:
    COP [set_sprite_priority] ( #30 )

  loc_06F70A:
    COP [mark_resume]
    COP [branch_if_near] ( #7F, #FF, #FF, #03, #03, &code_06F716 )
    RTL 
} >
]

code_06F716 {
    COP [repeat_begin] ( #$0010 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TSB $06

  code_06F72D:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FF, #FF, #03, #03, &code_06F72D )
    COP [repeat_begin] ( #$0010 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
    BRA loc_06F70A
}