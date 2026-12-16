---------------------------------------------

actor_0C9C96 [
  actor < #00, #00, #49, #00, #00, {

  code_0C9C9B:
    COP [gate_flag_expr] ( #$10D1, #$80D2 )
    COP [companion_sprite_reset]

  loc_0C9CA3:
    COP [mark_resume]
    COP [branch_if_in_rect] ( #7F, #$0717, #$0917, &code_0C9CB5 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA loc_0C9CA3
} >
]

code_0C9CB5 {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0C9CEA )
    COP [delay_frames] ( #$003C )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [queue_sfx_2] ( #0C )
    COP [repeat_begin] ( #$0032 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$01F6 )
    COP [set_flag] ( #$80D2 )
    COP [destroy_self]
    RTL 
}

string_0C9CEA `[DEF][TPL:B]Well, kid.[N]Come to see me off?[N]What a cute kid.[FIN]Thanks to you [N]my plan will succeed.[N][PAU:14]Well, kid.[N]Maybe we'll meet again.[END]`