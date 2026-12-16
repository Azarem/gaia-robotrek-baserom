---------------------------------------------

actor_07D773 [
  actor < #00, #00, #49, #00, #00, {

  code_07D778:
    COP [gate_flag] ( #$8092 )
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_07D7BB )
    COP [set_flag] ( #$8001 )
    COP [set_anim_spd] ( #01, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0B, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #05, #01 )
    COP [wait_anim_frames]
    COP [delay_frames] ( #$003C )
    COP [set_flag] ( #$8002 )
    COP [destroy_self]
    RTL 
} >
]

string_07D7BB `[DF2]Wait here, and the Deity[N]will come. We're scared[N]of him. We're getting[N]out of here![END]`