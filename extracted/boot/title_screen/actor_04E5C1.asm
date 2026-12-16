---------------------------------------------

actor_04E5C1 [
  actor < #00, #00, #48, #00, #00, {

  code_04E5C6:
    COP [adjust_pos_xy] ( #$0008, #$FFF8 )
    COP [load_spritemap] ( @spritemap_0F8000, #00 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [face_left]
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ loc_04E5E4
    RTL 

  loc_04E5E4:
    COP [set_anim_spd_vx] ( #05, #08, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #08 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd] ( #0D, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$012C )
    COP [set_anim] ( #2C )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
} >
]