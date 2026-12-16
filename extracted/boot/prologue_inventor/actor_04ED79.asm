?INCLUDE 'factory_functions'

---------------------------------------------

actor_04ED79 [
  actor < #00, #00, #4C, #00, #00, {

  code_04ED7E:
    COP [load_bitmap] ( $7FD000 )
    COP [delay_frames] ( #$0060 )
    COP [set_anim_spd_vx] ( #07, #0C, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #1A, #06 )
    COP [wait_anim_frames]
    COP [set_anim] ( #18 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #19, #C0 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #03, #01 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$003C )
    INC $09C0
    COP [mark_resume]
    LDA $09C0
    CMP #$0003
    BEQ loc_04EDC4
    RTL 

  loc_04EDC4:
    COP [set_sprite_palette] ( #0E )
    COP [set_anim_spd] ( #00, #20 )
    COP [wait_anim_frames]
    COP [set_anim] ( #1A )
    COP [wait_anim_done]
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [spawn_render_child] ( @factory_functions )
    LDA #$0007
    STA $09C0
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [spawn_render_child] ( @factory_functions.code_04F2FF )
    COP [repeat_begin] ( #$0002 )
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #03, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #07, #01 )
    COP [wait_anim_done]
    COP [set_anim] ( #27 )
    COP [wait_anim_done]
    COP [set_anim_vx] ( #06, #02 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [set_anim_vx] ( #06, #02 )
    COP [wait_anim_done]
    COP [set_anim] ( #27 )
    COP [wait_anim_done]
    COP [set_anim_vx] ( #07, #01 )
    COP [wait_anim_done]
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [repeat_yield]
    LDA #$000B
    STA $09C0
    COP [set_anim_spd] ( #1A, #20 )
    COP [wait_anim_frames]
    COP [mark_resume]
    RTL 
} >
]