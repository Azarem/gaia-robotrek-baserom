---------------------------------------------

actor_06BDFC [
  actor < #05, #00, #68, #00, #20, {

  code_06BE01:
    COP [set_sprite_priority] ( #30 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8007, &code_06BE0D )
    RTL 
} >
]

code_06BE0D {
    COP [repeat_begin] ( #$001E )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
    COP [destroy_self]
    RTL 
}