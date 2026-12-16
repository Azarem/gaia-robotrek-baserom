---------------------------------------------

actor_06BE27 [
  actor < #00, #00, #68, #00, #00, {

  code_06BE2C:
    COP [gate_flag] ( #$817F )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8006, &code_06BE39 )
    RTL 
} >
]

code_06BE39 {
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$8006 )
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [destroy_self]
    RTL 
}