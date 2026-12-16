?BANK 08

---------------------------------------------

actor_08B5F3 [
  actor < #00, #00, #49, #00, #00, {

  code_08B5F8:
    COP [gate_flag_expr] ( #$1150, #$8154 )

  loc_08B5FE:
    COP [branch_if_flag] ( #$8154, &code_08B60B )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_08B5FE
} >
]

code_08B60B {
    COP [set_anim_spd_vy] ( #09, #07, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [set_flag] ( #$8001 )
    COP [unmask_input] ( #$FF50 )
    COP [set_interact] ( &code_08B630 )
    COP [solid_on]

  code_08B625:
    COP [wait_facing] ( &code_08B625 )
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_08B625
}

code_08B630 {
    COP [switch_param] ( #06, #08, &code_08B642, &code_08B63D )
    COP [show_dialog] ( &string_08B6CB )
    RTL 
}

code_08B63D {
    COP [show_dialog] ( &string_08B69B )
    RTL 
}

code_08B642 {
    COP [show_dialog] ( &string_08B676 )
    RTL 
}

string_08B647 `[DEF]Really!?[N]Then we don't[N]have to go![N][NAM:0], go get 'em![END]`

string_08B676 `[DEF]I have a wife and child[N]at home. Thank you!![END]`

string_08B69B `[DEF][NAM:0], if you had[N]refused, we'd have had[N]to go. Thank you![END]`

string_08B6CB `[DEF]Thank you![N]Thank you![END]`