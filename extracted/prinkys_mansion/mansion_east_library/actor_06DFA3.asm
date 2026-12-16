---------------------------------------------

actor_06DFA3 [
  actor < #00, #00, #49, #00, #00, {

  code_06DFA8:
    COP [gate_flag] ( #$8060 )
    COP [branch_if_flag] ( #$805F, &code_06DFF3 )

  loc_06DFB2:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_in_rect] ( #7F, #$2620, #$272D, &code_06DFC2 )
    BRA loc_06DFB2
} >
]

code_06DFC2 {
    COP [mask_input] ( #$FF50 )
    COP [set_anim_spd_vy] ( #05, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06E16C )
    COP [start_screen_effect] ( #00, #00, #1E )
    COP [set_anim_spd_vy] ( #05, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06E17E )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$805F )
}

code_06DFF3 {
    COP [teleport_xy_facing] ( #27, #2A, #FF )
    COP [solid_on]
    COP [set_interact] ( &code_06E06D )
    COP [solid_on_at] ( #FD, #FB )
    COP [solid_on_at] ( #FE, #FB )
    COP [solid_on_at] ( #FF, #FB )
    COP [solid_on_at] ( #00, #FB )
    COP [solid_on_at] ( #01, #FB )
    COP [solid_on_at] ( #02, #FB )
    COP [solid_on_at] ( #03, #FB )

  code_06E01A:
    COP [branch_if_in_rect] ( #7F, #$2923, #$2D2A, &code_06E043 )
    COP [wait_facing] ( &code_06E01A )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_in_rect] ( #7F, #$2521, #$252C, &code_06E037 )
    BRA code_06E01A
}

code_06E037 {
    COP [branch_if_pad_clear] ( #$0800, &code_06E01A )
    COP [show_dialog] ( &string_06E1AC )
    BRA code_06E01A
}

code_06E043 {
    COP [wait_facing] ( &code_06E043 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #27, #2C, #01, &code_06E01A )
    COP [branch_if_at_xy_facing] ( #27, #2C, #FF, &code_06E05C )
    BRA code_06E01A
}

code_06E05C {
    COP [show_dialog] ( &string_06E1E3 )

  loc_06E060:
    COP [branch_if_pad] ( #$0800, &code_06E01A )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_06E060
}

code_06E06D {
    COP [show_dialog] ( &string_06E07B )
    COP [set_interact] ( &code_06E076 )
    RTL 
}

code_06E076 {
    COP [show_dialog] ( &string_06E0E0 )
    RTL 
}

string_06E07B `[DEF][TPL:4]What?[PAU:1E] Did I hear a voice[N]coming from this room?[FIN]What do you mean?[N]There's no one here.[N]Don't talk nonsense.[N]Go back to your room.[END]`

string_06E0E0 `[DEF][TPL:4]I'm gathering information.[N]This mansion is suspicious.[FIN][PAU:1E]Well,[N][PAU:1E]call it a journalist's[N]hunch.[FIN]OK,[N][PAU:1E]Go back to your room now.[N]And watch out for Hackers.[END]`

string_06E16C `[DFT][TPL:4]Hey... you...![END]`

string_06E17E `[DFT][TPL:4]I told you, didn't I?[N]It's dangerous here.[N][PAU:1E]Don't wander around![END]`

string_06E1AC `[DEF][TPL:4]Hey, hey. You're[N]interfering with my job.[N]Go back to your room![END]`

string_06E1E3 `[DEF][TPL:4]Go straight back to your[N]room![END]`