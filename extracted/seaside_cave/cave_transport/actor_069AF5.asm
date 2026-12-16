---------------------------------------------

actor_069AF5 [
  actor < #00, #00, #49, #00, #00, {

  code_069AFA:
    COP [gate_flag] ( #$8030 )
    COP [solid_on]
    COP [set_interact] ( &code_069B65 )
    COP [branch_if_flag] ( #$8006, &code_069B12 )
    COP [solid_on_at] ( #07, #FF )
    COP [solid_on_at] ( #07, #00 )
} >
]

code_069B12 {
    COP [wait_facing] ( &code_069B12 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_x_3way] ( #$0070, &code_069B25, &code_069B25, &code_069B12 )
}

code_069B25 {
    COP [solid_on_at] ( #07, #FF )
    COP [solid_on_at] ( #07, #00 )
    COP [branch_if_x_facing] ( #11, #FF, &code_069B35 )
    BRA code_069B12
}

code_069B35 {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8004, &code_069B52 )
    COP [branch_if_pad_clear] ( #$0100, &code_069B12 )
    COP [set_anim_spd] ( #03, #1E )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_069BA9 )
    BRA code_069B12
}

code_069B52 {
    COP [solid_off_at] ( #07, #FF )
    COP [solid_off_at] ( #07, #00 )

  code_069B5A:
    COP [wait_facing] ( &code_069B5A )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_069B5A
}

code_069B65 {
    COP [show_dialog] ( &string_069B6A )
    RTL 
}

string_069B6A `[DEF]Give up and go to work.[N]If you work hard,[N]you can become a Soldier[N]like me.[END]`

string_069BA9 `[DEF]Hey![N]You keep hanging around[N]and I'll put a ball and[N]chain on you![END]`