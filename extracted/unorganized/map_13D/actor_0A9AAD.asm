---------------------------------------------

actor_0A9AAD [
  actor < #00, #00, #49, #00, #00, {

  code_0A9AB2:
    COP [set_interact] ( &code_0A9AE3 )
    COP [solid_on]

  code_0A9AB8:
    COP [mark_resume]
    COP [wait_facing] ( &code_0A9AB8 )
    COP [wander_rect] ( #10, #1C, #15, #1A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0A9AB8

  code_0A9ACC:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0A9AD0:
    COP [mark_resume]
    COP [follower_step_anim] ( #08, #00, #0A, #$0000 )
    COP [wait_anim_frames]
    BRA loc_0A9AD0

  loc_0A9ADD:
    SBC $9A, S
    COP [solid_on]
    BRA code_0A9AB8
} >
]

code_0A9AE3 {
    COP [branch_if_companions] ( #$0002, &code_0A9AEE )
    COP [show_dialog] ( &string_0A9AF8 )
    RTL 
}

code_0A9AEE {
    COP [show_dialog] ( &string_0A9B54 )
    COP [set_resume] ( @code_0A9ACC )
    RTL 
}

string_0A9AF8 `[DEF]Are you Carl's friend?[N]Sorry, but he's studying[N]just now.[FIN]He's not behaving very[N]well, so I'm making[N]him study.[END]`

string_0A9B54 `[DEF][N]A mouse![END]`