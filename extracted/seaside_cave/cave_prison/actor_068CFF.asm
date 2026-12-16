---------------------------------------------

actor_068CFF [
  actor < #00, #00, #49, #00, #00, {

  code_068D04:
    COP [gate_flag] ( #$8021 )
    COP [solid_on]
    COP [set_interact] ( &code_068D62 )

  code_068D0E:
    COP [branch_if_flag] ( #$8002, &code_068D34 )
    COP [branch_if_flag] ( #$8001, &code_068D25 )
    COP [wait_facing] ( &code_068D0E )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    BRA code_068D0E
} >
]

code_068D25 {
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_068D7A )
    COP [set_flag] ( #$0001 )
    BRA code_068D0E
}

code_068D34 {
    COP [set_anim_spd] ( #01, #28 )
    COP [wait_anim_frames]
    COP [solid_off]
    COP [set_flag] ( #$83C3 )
    COP [set_anim_spd_vx] ( #07, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #05, #02, #02 )
    COP [wait_anim_frames]
    COP [start_screen_effect_vx] ( #01, #01, #20, #01 )
    COP [set_anim_spd_vy] ( #05, #03, #02 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8021 )
    COP [destroy_self]
    RTL 
}

code_068D62 {
    COP [show_dialog] ( &string_068D6B )
    COP [set_flag] ( #$8001 )
    RTL 
}

string_068D6B `[DEF][DLY:7].........[DLY:0][END]`

string_068D7A `[DEF]Waaah! I thought that[N]help had come, but it[N]hasn't![END]`