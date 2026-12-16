---------------------------------------------

actor_0CE4BB [
  actor < #00, #00, #49, #00, #00, {

  code_0CE4C0:
    COP [mark_resume]
    COP [branch_if_y_facing] ( #30, #01, &code_0CE4C9 )
    RTL 
} >
]

code_0CE4C9 {
    COP [branch_if_flag] ( #$8001, &code_0CE4DC )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8002, &code_0CE4E3 )
    BRA code_0CE4C9
}

code_0CE4DC {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_0CE4C9
}

code_0CE4E3 {
    COP [delay_frames] ( #$003C )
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