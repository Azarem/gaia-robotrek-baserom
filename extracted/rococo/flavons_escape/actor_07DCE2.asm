---------------------------------------------

actor_07DCE2 [
  actor < #03, #00, #49, #00, #00, {

  code_07DCE7:
    COP [mask_input] ( #$FF50 )
    STZ $30
    COP [screen_shake] ( #01, #10, #20, #E0, #20, #C0, #20, #E0, #20, #C0 )
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd_vx] ( #07, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [queue_sfx_3] ( #13 )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$0014 )
    COP [queue_sfx_3] ( #13 )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_07DD44 )
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd_vx] ( #06, #04, #02 )
    COP [wait_anim_frames]
    COP [request_map] ( #$006D, #04, #00, #08, #0B )
    COP [destroy_self]
    RTL 
} >
]

string_07DD44 `[DEF][TPL:F]...........[N]...........[N]...........[END]`