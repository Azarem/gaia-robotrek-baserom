---------------------------------------------

actor_05A48F [
  actor < #00, #00, #69, #00, #01, {

  code_05A494:
    COP [set_interact] ( &code_05A50A )

  code_05A498:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_near] ( #FF, #F9, #FC, #06, #04, &code_05A498 )
    COP [branch_if_flag] ( #$0005, &code_05A498 )
    COP [branch_if_y_facing] ( #17, #FF, &code_05A4B4 )
    BRA code_05A498
} >
]

code_05A4B4 {
    COP [mask_input] ( #$FFF0 )
    LDA #$2000
    TRB $06
    COP [set_anim_spd_vy] ( #04, #02, #01 )
    COP [wait_anim_frames]
    COP [repeat_begin] ( #$0002 )
    COP [set_anim_spd] ( #00, #20 )
    COP [wait_anim_frames]
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [repeat_yield]
    COP [repeat_begin] ( #$0002 )
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [set_anim] ( #09 )
    COP [wait_anim_done]
    COP [repeat_yield]
    COP [set_anim_spd_vy] ( #05, #02, #02 )
    COP [wait_anim_frames]
    LDA #$2000
    TSB $06
    COP [set_tile_at] ( #00, #$FC00 )
    COP [queue_sfx_3] ( #10 )
    LDA #$0100
    TSB $06
    COP [set_flag] ( #$0005 )
    COP [unmask_input] ( #$FFF0 )
    COP [mark_resume]
    RTL 
}

code_05A50A {
    COP [queue_player_script] ( #01, &code_05A510 )
    RTL 
}

code_05A510 {
    COP [set_flag] ( #$8005 )
    LDA #$0100
    TRB $06
    COP [queue_sfx_3] ( #08 )
    COP [delay_frames] ( #$0020 )
    COP [set_tile_at] ( #00, #$FD00 )
    COP [queue_sfx_3] ( #10 )
    COP [set_resume] ( @code_05A498 )
    RTL 
}