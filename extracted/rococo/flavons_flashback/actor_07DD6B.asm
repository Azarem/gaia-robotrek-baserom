---------------------------------------------

actor_07DD6B [
  actor < #02, #00, #49, #00, #00, {

  code_07DD70:
    COP [gate_flag] ( #$007F )
    COP [mask_input] ( #$FF50 )
    STZ $30
    COP [screen_shake] ( #01, #10, #20, #E0, #20, #C0, #20, #E0, #20, #C0 )
    COP [delay_frames] ( #$001E )
    COP [set_anim_spd_vx] ( #06, #03, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #01, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #02, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #01, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #01, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #20 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_07DDF4 )
    COP [delay_frames] ( #$0078 )
    COP [request_map] ( #$001A, #06, #01, #17, #17 )
    COP [mark_resume]
    RTL 
} >
]

string_07DDF4 `[DEF][TPL:F][DLY:6]...........[N][PAU:1E]...[DLY:0]Akihabara...[END]`

string_07DE19 `[DEF][N]Squeak! Squeak![END]`