---------------------------------------------

actor_06A2A4 [
  actor < #0F, #00, #68, #00, #00, {

  code_06A2A9:
    COP [set_sprite_priority] ( #30 )
    COP [mark_resume]
    COP [branch_if_flags] ( #$4005, #$002D, &code_06A2B7 )
    RTL 
} >
]

code_06A2B7 {
    LDA #$2000
    TRB $06
    COP [adjust_pos_y] ( #$0006 )

  loc_06A2C0:
    COP [set_anim] ( #0F )
    COP [wait_anim_done]
    BRA loc_06A2C0
}