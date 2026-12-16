---------------------------------------------

actor_0999F3 [
  actor < #00, #00, #49, #80, #00, {

  code_0999F8:
    COP [gate_flag] ( #$8094 )
    COP [solid_on]
    COP [set_interact] ( &code_099A0F )

  code_099A02:
    COP [mark_resume]
    COP [wait_facing] ( &code_099A02 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_099A02
} >
]

code_099A0F {
    COP [branch_if_rel_xy_facing] ( #00, #FD, #FF, &code_099A28 )
    COP [branch_if_flags] ( #$10A1, #$00A5, &code_099A23 )
    COP [show_dialog] ( &string_099A2D )
    RTL 
}

code_099A23 {
    COP [show_dialog] ( &string_099A45 )
    RTL 
}

code_099A28 {
    COP [show_dialog] ( &string_099A98 )
    RTL 
}

string_099A2D `[DEF]Hey. Just[N]wait your turn.[END]`

string_099A45 `[DEF]There's no [PAL:2]Delivery Man,[PAL:0][N]so the cook is[N]crabby with everyone...[N][PAU:14]Help is short everywhere.[END]`

string_099A98 `[DEF]An "A lunchˮ, and hurry![N]I have to go on Mouse[N]hunting duty. There are[N]lots of mice lately.[END]`