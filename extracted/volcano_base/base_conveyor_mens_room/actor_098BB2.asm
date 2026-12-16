---------------------------------------------

actor_098BB2 [
  actor < #00, #00, #49, #00, #00, {

  code_098BB7:
    COP [branch_if_flags] ( #$108F, #$008B, &code_098BEF )
    COP [gate_flag_expr] ( #$1087, #$808B )
    COP [teleport_xy_facing] ( #08, #13, #00 )

  loc_098BCA:
    COP [branch_if_flag] ( #$8001, &code_098BD7 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_098BCA
} >
]

code_098BD7 {
    COP [set_anim_spd_vy] ( #04, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_098C22 )
    COP [set_flag] ( #$808F )
    COP [unmask_input] ( #$FF50 )
}

code_098BEF {
    COP [solid_on]
    COP [set_interact] ( &code_098C10 )

  code_098BF5:
    COP [wait_facing] ( &code_098BF5 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_098BF5

  code_098C00:
    COP [solid_off]
    COP [set_anim_spd_vy] ( #05, #03, #02 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_098C10 {
    COP [show_dialog] ( &string_098C5D )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$808B )
    COP [set_resume] ( @code_098C00 )
    RTL 
}

string_098C22 `[DF2]It's me, Kotetsu.[N][N]The invitation tricked[N]you, too? What a shame.[END]`

string_098C5D `[DEF]What are you doing here?[N]...Be quiet! This is one[N]of my important jobs.[FIN]Aren't you the one having[N]trouble getting out?[N][PAU:14]There's something I want[N]to loan you. Come with me![END]`