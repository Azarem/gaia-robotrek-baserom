---------------------------------------------

actor_06B0E2 [
  actor < #00, #00, #49, #00, #00, {

  code_06B0E7:
    COP [gate_flag] ( #$8077 )
    COP [solid_on]
    COP [set_interact] ( &code_06B16E )

  code_06B0F1:
    COP [branch_if_flag] ( #$8001, &code_06B102 )
    COP [wait_facing] ( &code_06B0F1 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_06B0F1
} >
]

code_06B102 {
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_anim_spd] ( #03, #28 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #28 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8003 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0077 )
    COP [show_dialog] ( &string_06B1BB )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06B1DF )

  loc_06B131:
    COP [walk_to_y] ( #0C, #03, #2D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06B131

  loc_06B13E:
    COP [solid_off]
    COP [set_anim_spd_vy] ( #00, #10, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #10 )
    COP [wait_anim_frames]

  loc_06B14D:
    COP [walk_to_x] ( #0F, #03, #27 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06B14D

  loc_06B15A:
    COP [walk_to_y] ( #0C, #03, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06B15A

  loc_06B167:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_06B16E {
    COP [branch_if_flag] ( #$8076, &code_06B179 )
    COP [show_dialog] ( &string_06B182 )
    RTL 
}

code_06B179 {
    COP [show_dialog] ( &string_06B19C )
    COP [set_flag] ( #$8001 )
    RTL 
}

string_06B182 `[DEF][TPL:4]Hey! Get rid of[N]this mouse![END]`

string_06B19C `[DEF][TPL:4]... What?[N]There's a[N]mouse in my bag?![END]`

string_06B1BB `[DEF][TPL:4]... You say there was[N]a mouse in my bag...[NXT]`

string_06B1DF `[DEF]... Anyway, have you[N]seen the strange dolls?[N]There's a suspicious man[N]following them around.[FIN]Where could a mouse go[N]in a confined space?[N]I don't need this![END]`