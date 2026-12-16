---------------------------------------------

actor_09E6C5 [
  actor < #00, #00, #49, #00, #00, {

  code_09E6CA:
    COP [gate_flag] ( #$8358 )
    COP [spawn_screen_effect] ( #32 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_09E78B )
    COP [set_anim_spd_vy] ( #05, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #01, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #04, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #40 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09E7AE )
    COP [set_flag] ( #$8358 )
    COP [solid_off]

  loc_09E730:
    COP [walk_to_x] ( #06, #02, #12 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E730

  loc_09E73D:
    COP [walk_to_y] ( #04, #01, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E73D

  loc_09E74A:
    COP [walk_to_x] ( #06, #02, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E74A

  loc_09E757:
    COP [unmask_input] ( #$FF50 )

  loc_09E75B:
    COP [walk_to_y] ( #04, #01, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E75B

  loc_09E768:
    COP [walk_to_x] ( #06, #02, #1A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E768

  loc_09E775:
    COP [walk_to_y] ( #04, #01, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09E775

  loc_09E782:
    COP [set_flag] ( #$0323 )
    COP [solid_off]
    COP [destroy_self]
    RTL 
} >
]

string_09E78B `[DEF][TPL:C]This......[N][PAU:1E]Rask's spaceship!?[END]`

string_09E7AE `[DEF][TPL:C]It's broken up, it looks[N]like parts are missing...[N][PAU:1E]But who...?[PAU:1E] What for...?[FIN]I've got a bad feeling...[N]Sorry, I'll go first.[N][PAU:1E]If we had lights...[N][PAU:1E]Sorry, take care![END]`