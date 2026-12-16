---------------------------------------------

actor_04E651 [
  actor < #00, #00, #48, #00, #00, {

  code_04E656:
    COP [adjust_pos_xy] ( #$FFE0, #$FFF8 )
    COP [mark_resume]
    LDA $09C0
    BNE loc_04E664
    RTL 

  loc_04E664:
    COP [set_anim_spd_vx] ( #07, #08, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #0B, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #0B, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #05, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #17, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #1A, #0D, #02 )
    COP [wait_anim_frames]
    COP [adjust_pos_x] ( #$FFE0 )
    COP [delay_frames] ( #$0078 )
    INC $09C2
    COP [set_anim_spd_vx] ( #0B, #08, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #07, #04 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #10 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$00C8 )
    COP [set_anim_spd] ( #17, #08 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #1A, #08, #02 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
} >
]