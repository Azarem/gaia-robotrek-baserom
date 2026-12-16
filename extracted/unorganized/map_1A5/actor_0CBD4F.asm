---------------------------------------------

actor_0CBD4F [
  actor < #00, #00, #49, #00, #00, {

  code_0CBD54:
    COP [gate_flag_expr] ( #$1146, #$815F )
    COP [solid_on]
    COP [set_interact] ( &code_0CBDA7 )

  code_0CBD60:
    COP [wait_facing] ( &code_0CBD60 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0CBD60

  code_0CBD6B:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [spawn_render_child] ( @code_0CBD89 )
    COP [wait_flag] ( #$0001 )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #05, #02, #02 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]

code_0CBD89 {
    COP [queue_sfx_3] ( #22 )
    COP [set_bitmap_overlay] ( #00, #01 )
    COP [bitmap_render_wait]
    COP [set_tile_at] ( #00, #$F5FF )
    COP [set_bitmap_overlay] ( #02, #01 )
    COP [bitmap_render_wait]
    STZ $0553
    COP [set_flag] ( #$8001 )
    COP [destroy_self]
    RTL 
}

code_0CBDA7 {
    COP [branch_if_companions] ( #$0002, &code_0CBDBF )
    COP [show_dialog] ( &string_0CBDC4 )
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_0CBD6B )
    COP [set_flag] ( #$815F )
    RTL 
}

code_0CBDBF {
    COP [show_dialog] ( &string_0CBE0E )
    RTL 
}

string_0CBDC4 `[DEF][TPL:4]Look! [NAM:0]![N][PAU:1E]The elevator's moving![N][PAU:1E]Get in![FIN]I can't stand a place with[N]mice. Sorry![END]`

string_0CBE0E `[DEF][TPL:4]Oh! A mouse![N][NAM:0],what are you doing!?[N]The elevator's moving![END]`