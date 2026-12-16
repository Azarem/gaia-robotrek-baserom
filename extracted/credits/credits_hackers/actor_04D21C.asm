?BANK 04

---------------------------------------------

actor_04D21C [
  actor < #02, #00, #48, #00, #00, {

  code_04D221:
    COP [repeat_begin] ( #$0003 )
    COP [delay_frames] ( #$0078 )
    COP [set_anim_spd] ( #16, #08 )
    COP [wait_anim_frames]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [repeat_yield]
    COP [set_anim_spd] ( #02, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #1D, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #1C, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #1D, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #1C, #50 )
    COP [wait_anim_frames]
    INC $09C0
    COP [set_anim_spd] ( #0F, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #17, #04 )
    COP [wait_anim_frames]
} >
]

code_04D263 {
    COP [walk_to_x] ( #1B, #01, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_04D263

  loc_04D270:
    COP [destroy_self]
    RTL 
}