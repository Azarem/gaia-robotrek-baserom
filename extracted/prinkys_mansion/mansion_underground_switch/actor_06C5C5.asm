---------------------------------------------

actor_06C5C5 [
  actor < #00, #00, #49, #00, #00, {

  code_06C5CA:
    COP [gate_flag] ( #$81AE )
    COP [solid_on]
    COP [set_interact] ( &code_06C6A8 )

  code_06C5D4:
    COP [wait_facing] ( &code_06C5D4 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_06C636 )
    COP [branch_if_flag] ( #$002C, &code_06C5F1 )
    COP [branch_if_flag] ( #$002B, &code_06C613 )
    BRA code_06C5D4
} >
]

code_06C5F1 {
    COP [branch_if_in_rect] ( #7F, #$2A09, #$2A0D, &code_06C5FC )
    BRA code_06C5D4
}

code_06C5FC {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_06C71F )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$802C )
    BRA code_06C5D4
}

code_06C613 {
    COP [solid_on_at] ( #FB, #03 )
    COP [solid_on_at] ( #FB, #04 )
    COP [solid_on_at] ( #FB, #05 )
    COP [branch_if_in_rect] ( #7F, #$2707, #$2907, &code_06C62A )
    BRA code_06C5D4
}

code_06C62A {
    COP [branch_if_pad_clear] ( #$0200, &code_06C5D4 )
    COP [show_dialog] ( &string_06C788 )
    BRA code_06C5D4
}

code_06C636 {
    COP [show_dialog] ( &string_06C7CA )

  loc_06C63A:
    COP [walk_to_y] ( #04, #01, #2A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06C63A

  loc_06C647:
    COP [walk_to_x] ( #07, #01, #02 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06C647

  loc_06C654:
    COP [solid_off]
    COP [set_anim_spd_vx] ( #06, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #02, #0A )
    COP [wait_anim_frames]

  loc_06C663:
    COP [walk_to_y] ( #04, #01, #29 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06C663

  loc_06C670:
    COP [branch_if_tile_at] ( #00, #FE, #EA, &code_06C68B )

  loc_06C677:
    COP [walk_to_y] ( #04, #01, #22 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06C677

  loc_06C684:
    COP [set_flag] ( #$81AE )
    COP [destroy_self]
    RTL 
}

code_06C68B {
    COP [queue_sfx_3] ( #10 )
    COP [set_flag] ( #$8065 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #05, #32, #02, #26 )
    STZ $30
    COP [redraw_tile_rows] ( #00, #02, #05, #32, #0A, #09 )
    BRA loc_06C677
}

code_06C6A8 {
    COP [branch_if_flag] ( #$805C, &code_06C6B3 )
    COP [show_dialog] ( &string_06C6B8 )
    RTL 
}

code_06C6B3 {
    COP [show_dialog] ( &string_06C6F6 )
    RTL 
}

string_06C6B8 `[DEF][TPL:4]Ever since I saw him.[N][PAL:2]You must look for his dog![N][PAL:0]The dog has his medicine.[END]`

string_06C6F6 `[DEF][TPL:4]You're terrific![N]Thanks to you he,[N]too, is saved![END]`

string_06C71F `[DF2][TPL:4]You!! Still here!?[N][PAU:28]...I mean, good timing![FIN]He is wounded.[N][PAL:2]Will you help us[N]look for his dog?[N][PAL:0]The dog has his medicine.[END]`

string_06C788 `[DEF][TPL:4]Wait!? Would you desert[N]a wounded man? Listen[N]to my story first![END]`

string_06C7CA `[DEF][TPL:4]Well,[FIN][PAU:1E]back to work! The Hackers[N]are up to something[N]in this mansion![FIN]What is their goal?[N]I have to find out[N]what it is![N][PAU:1E]Well, Flavon, take care.[FIN][NAM:0], hurry up! Go!![END]`