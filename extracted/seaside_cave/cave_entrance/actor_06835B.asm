---------------------------------------------

actor_06835B [
  actor < #00, #00, #49, #00, #00, {

  code_068360:
    COP [gate_flag_expr] ( #$1024, #$8026 )
    COP [solid_on]
    COP [set_interact] ( &code_0683CB )

  code_06836C:
    COP [branch_if_flag] ( #$8006, &code_06837D )
    COP [wait_facing] ( &code_06836C )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_06836C
} >
]

code_06837D {
    COP [solid_off]
    COP [set_anim_spd_vy] ( #05, #01, #11 )
    COP [wait_anim_frames]
    COP [solid_on]

  code_068388:
    COP [branch_if_flag] ( #$8004, &code_068399 )
    COP [wait_facing] ( &code_068388 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_068388
}

code_068399 {
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #01, #11 )
    COP [wait_anim_frames]

  loc_0683A2:
    COP [branch_if_flag] ( #$8005, &code_0683AF )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA loc_0683A2
}

code_0683AF {
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd_vy] ( #04, #01, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #06, #01, #12 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #01, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}

code_0683CB {
    COP [show_dialog] ( &string_0683D4 )
    COP [set_flag] ( #$8002 )
    RTL 
}

string_0683D4 `[DEF]They say he's a great[N]inventor. The Mayor[N]vouched for him, so[N]he must be good.[END]`