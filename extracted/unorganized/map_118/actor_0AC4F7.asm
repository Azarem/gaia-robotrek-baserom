---------------------------------------------

actor_0AC4F7 [
  actor < #00, #00, #49, #00, #00, {

  code_0AC4FC:
    COP [gate_flag] ( #$80E5 )

  loc_0AC500:
    COP [mark_resume]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$1002, #$00E5, &code_0AC511 )
    BRA loc_0AC500
} >
]

code_0AC511 {
    COP [branch_if_at_xy_facing] ( #17, #3A, #01, &code_0AC51A )
    BRA loc_0AC500
}

code_0AC51A {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8001 )
    COP [show_dialog] ( &string_0AC538 )
    COP [set_flag] ( #$0001 )
    COP [show_dialog] ( &string_0AC56C )
    COP [set_flag] ( #$80E5 )
    COP [mask_input] ( #$FFF0 )
    BRA loc_0AC500
}

string_0AC538 `[DF2][TPL:A]Hey, guys. Listen! Thanks[N]to you we've gathered[N]3 [TPL:0]![NXT]`

string_0AC56C `[DF2]This is a real start![N]We'll show our power by[N]occupying Quintenix! And we[N]have a [PAL:2]new weapon[PAL:0].[FIN]OK, guys, let's go for it![N]This is a good chance to[N]show our power to the[N]people on our home planet![END]`