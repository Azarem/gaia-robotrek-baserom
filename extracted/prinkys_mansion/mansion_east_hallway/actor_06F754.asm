---------------------------------------------

actor_06F754 [
  actor < #00, #00, #49, #00, #00, {

  code_06F759:
    COP [set_sprite_priority] ( #30 )

  loc_06F75C:
    COP [mark_resume]
    COP [branch_if_near] ( #7F, #FF, #00, #01, #0C, &code_06F768 )
    RTL 
} >
]

code_06F768 {
    LDA #$2000
    TSB $06

  code_06F76D:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #7F, #FF, #00, #01, #0C, &code_06F76D )
    LDA #$2000
    TRB $06
    BRA loc_06F75C
}