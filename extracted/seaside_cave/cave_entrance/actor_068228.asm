---------------------------------------------

actor_068228 [
  actor < #00, #00, #49, #00, #00, {

  code_06822D:
    COP [gate_flag_expr] ( #$1024, #$8026 )
    COP [solid_on]
    COP [set_interact] ( &code_0682C4 )
    COP [solid_on_at] ( #FF, #FF )

  code_06823D:
    COP [branch_if_at_xy_facing] ( #06, #17, #01, &code_06824F )
    COP [wait_facing] ( &code_06823D )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_06823D
} >
]

code_06824F {
    COP [branch_if_flag] ( #$8006, &code_068260 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_06824F
}

code_068260 {
    COP [solid_off_at] ( #FF, #FF )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #05, #01, #11 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [solid_on]

  code_068273:
    COP [branch_if_flag] ( #$8004, &code_068284 )
    COP [wait_facing] ( &code_068273 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_068273
}

code_068284 {
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_068325 )
    COP [set_flag] ( #$8005 )
    COP [delay_frames] ( #$001E )
    COP [mask_input] ( #$FF50 )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #01, #11 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #01, #01 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8026 )
    COP [destroy_self]
    RTL 
}

code_0682C4 {
    COP [show_dialog] ( &string_0682CD )
    COP [set_flag] ( #$8001 )
    RTL 
}

string_0682CD `[DEF]Dr.Einst used[N]a bomb to blow up[N]the fallen rocks.[N]That's good.[END]`

string_068306 `[DEF]Hey! Kid!![N]Stop right there!![END]`

string_068325 `[DEF][DLY:7].........[N][DLY:0][PAU:3C]Let's go back to town[N]and figure out[N]what to do![END]`