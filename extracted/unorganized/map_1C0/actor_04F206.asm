---------------------------------------------

actor_04F206 [
  actor < #28, #00, #68, #00, #00, {

  code_04F20B:
    COP [mark_resume]
    LDA $09C0
    CMP #$0003
    BEQ loc_04F216
    RTL 

  loc_04F216:
    COP [delay_frames] ( #$0050 )
    LDA #$2000
    TRB $06
    COP [set_anim_accel] ( #28, #00, #1A )
    COP [wait_anim_done]
    COP [set_anim_spd_vy] ( #32, #02, #01 )
    COP [wait_anim_frames]
    INC $09C0
    COP [delay_frames] ( #$001E )
    COP [set_anim] ( #35 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [set_anim] ( #3A )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0020 )
    INC $09C0
    LDA #$2000
    TSB $06
    COP [mark_resume]
    LDA $09C0
    CMP #$0008
    BEQ loc_04F259
    RTL 

  loc_04F259:
    LDA #$2000
    TRB $06
    COP [set_sprite_priority] ( #30 )
    COP [teleport_xy_facing] ( #0B, #08, #00 )

  loc_04F266:
    COP [set_anim_spd] ( #38, #10 )
    COP [wait_anim_frames]
    COP [set_anim] ( #30 )
    COP [wait_anim_done]
    LDA $09C0
    CMP #$0009
    BNE loc_04F266
    COP [set_sprite_priority] ( #20 )
    COP [teleport_xy_facing] ( #04, #09, #00 )
    COP [set_anim] ( #36 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$000B
    BEQ loc_04F291
    RTL 

  loc_04F291:
    COP [delay_frames] ( #$005C )

  loc_04F295:
    COP [set_anim] ( #3A )
    COP [wait_anim_done]
    BRA loc_04F295
} >
]