---------------------------------------------

actor_04E60C [
  actor < #00, #00, #48, #00, #00, {

  code_04E611:
    COP [adjust_pos_xy] ( #$FFE8, #$FFF8 )
    COP [face_right]
    COP [mark_resume]
    LDA $09C2
    BNE loc_04E621
    RTL 

  loc_04E621:
    COP [set_anim_spd_vx] ( #07, #04, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #07, #06 )
    COP [wait_anim_frames]
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [load_spritemap] ( @spritemap_128000, #00 )
    COP [set_sprite_nametable] ( #00 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [destroy_self]
    RTL 
} >
]