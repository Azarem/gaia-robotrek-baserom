---------------------------------------------

actor_06EE38 [
  actor < #00, #00, #49, #00, #00, {

  code_06EE3D:
    COP [gate_flag] ( #$806A )

  loc_06EE41:
    COP [branch_if_flag] ( #$806A, &code_06EE75 )
    COP [branch_if_flag] ( #$8003, &code_06EE6E )
    COP [branch_if_flag] ( #$8002, &code_06EE67 )
    COP [branch_if_flag] ( #$8001, &code_06EE60 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_06EE41
} >
]

code_06EE60 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_06EE41
}

code_06EE67 {
    COP [set_anim] ( #14 )
    COP [wait_anim_done]
    BRA loc_06EE41
}

code_06EE6E {
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    BRA loc_06EE41
}

code_06EE75 {
    COP [queue_sfx_3] ( #10 )
    COP [delay_frames] ( #$0020 )
    COP [adjust_pos_xy] ( #$0070, #$0020 )
    COP [set_anim_spd_vy] ( #18, #0F, #01 )
    COP [wait_anim_frames]
    BRA loc_06EE8B

  loc_06EE8B:
    COP [set_anim_spd_vx] ( #1A, #09, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #18, #03, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}