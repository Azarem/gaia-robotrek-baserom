---------------------------------------------

actor_04E537 [
  actor < #00, #00, #4C, #00, #00, {

  code_04E53C:
    LDA #$0000
    STA $7E3820
    COP [adjust_pos_y] ( #$FFF8 )
    COP [load_bitmap] ( $7FD000 )
    COP [set_sprite_palette] ( #00 )
    STZ $09C0
    STZ $09C2
    COP [delay_frames] ( #$00B4 )
    INC $09C0
    COP [set_anim_spd_vx] ( #06, #10, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #20 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #06, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #02, #20 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #06, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #02, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #08, #01 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$00B4 )
    INC $09C0
    COP [set_anim_spd_vx] ( #06, #08, #02 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$00C0 )
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd] ( #20, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0168 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$00B4 )
    COP [request_map] ( #$0006, #01, #01, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]