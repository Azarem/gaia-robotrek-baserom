---------------------------------------------

actor_07E174 [
  actor < #00, #00, #49, #00, #00, {

  code_07E179:
    COP [gate_flag_expr] ( #$1097, #$834A )
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_07E1EB )
    COP [set_flag] ( #$8001 )
    COP [set_anim_spd] ( #0C, #03 )
    COP [wait_anim_frames]
    COP [queue_sfx_2] ( #1F )
    STZ $30
    COP [redraw_tile_rows] ( #00, #00, #21, #35, #17, #32 )
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [set_flag] ( #$834A )
    COP [set_flag] ( #$8369 )
    COP [show_dialog] ( &string_07E22A )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #01, #11 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8002 )
    COP [set_anim_spd_vy] ( #04, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #03, #01 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]

string_07E1EB `[DEF]We dedicate this dance to[N]the Deity! An ancient[N]traditional dance![END]`

string_07E22A `[DEF]The road to the Deity is[N]open, and his messenger[N]can go on. Our job[N]is finished.[END]`