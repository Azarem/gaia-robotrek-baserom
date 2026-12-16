---------------------------------------------

actor_04F0FA [
  actor < #26, #00, #68, #00, #00, {

  code_04F0FF:
    COP [mark_resume]
    LDA $09C0
    CMP #$0003
    BEQ loc_04F10A
    RTL 

  loc_04F10A:
    LDA #$2000
    TRB $06
    COP [set_anim_accel] ( #26, #00, #1A )
    COP [wait_anim_done]
    COP [set_anim_spd_vy] ( #31, #03, #01 )
    COP [wait_anim_frames]
    INC $09C0
    COP [set_anim] ( #34 )
    COP [wait_anim_done]
    COP [mark_resume]
    LDA $09C0
    CMP #$0005
    BEQ loc_04F130
    RTL 

  loc_04F130:
    COP [delay_frames] ( #$001E )
    COP [set_anim] ( #33 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [set_anim] ( #39 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0020 )
    COP [delay_frames] ( #$0020 )
    COP [teleport_xy_facing] ( #0D, #0C, #00 )
    COP [set_anim_vy] ( #2A, #02 )
    COP [wait_anim_done]
    COP [spawn_render_child_flags] ( @code_04F1F1, #$0800 )
    COP [set_anim_vy] ( #2A, #02 )
    COP [wait_anim_done]
    COP [spawn_render_child_flags] ( @code_04F1F1, #$0800 )
    COP [set_anim_vy] ( #2A, #02 )
    COP [wait_anim_done]
    COP [spawn_render_child_flags] ( @code_04F1F1, #$0800 )
    COP [set_anim_vy] ( #2A, #02 )
    COP [wait_anim_done]
    COP [spawn_render_child_flags] ( @code_04F1F1, #$0800 )
    COP [set_anim_vy] ( #2A, #02 )
    COP [wait_anim_done]
    COP [spawn_render_child_flags] ( @code_04F1F1, #$0800 )
    INC $09C0
    COP [mark_resume]
    LDA $09C0
    CMP #$0008
    BEQ loc_04F19E
    RTL 

  loc_04F19E:
    COP [spawn_render_child_flags] ( @code_04F1F9, #$0800 )
    COP [teleport_xy_facing] ( #0C, #06, #00 )
    COP [set_anim_spd] ( #37, #40 )
    COP [wait_anim_frames]

  loc_04F1B0:
    COP [set_anim] ( #2F )
    COP [wait_anim_done]
    LDA $09C0
    CMP #$0009
    BNE loc_04F1B0
    COP [set_anim_spd] ( #2F, #04 )
    COP [wait_anim_frames]
    COP [teleport_xy_facing] ( #0A, #0A, #00 )
    COP [face_left]
    COP [set_anim_spd_vx] ( #27, #03, #01 )
    COP [wait_anim_frames]
    COP [face_right]
    COP [set_anim] ( #34 )
    COP [wait_anim_done]
    INC $09C0
    COP [mark_resume]
    LDA $09C0
    CMP #$000B
    BEQ loc_04F1E6
    RTL 

  loc_04F1E6:
    COP [delay_frames] ( #$005C )

  loc_04F1EA:
    COP [set_anim] ( #39 )
    COP [wait_anim_done]
    BRA loc_04F1EA
} >
]

code_04F1F1 {
    COP [set_anim] ( #2B )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}

code_04F1F9 {
    LDA #$1000
    TSB $08
    COP [set_anim] ( #2C )
    COP [wait_anim_done]
    COP [mark_resume]
    RTL 
}