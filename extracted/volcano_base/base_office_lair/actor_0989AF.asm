---------------------------------------------

actor_0989AF [
  actor < #00, #00, #49, #00, #00, {

  code_0989B4:
    COP [gate_flag] ( #$8093 )

  code_0989B8:
    COP [mark_resume]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$0002, &code_0989B8 )
    COP [branch_if_pad] ( #$0B00, &code_0989CD )
    BRA code_0989B8
} >
]

code_0989CD {
    COP [mask_input] ( #$FF50 )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #05, #03, #12 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0989F5 )
    COP [set_anim_spd_vy] ( #08, #03, #01 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_098A9B )
    COP [set_flag] ( #$8001 )
    COP [destroy_self]
    RTL 
}

string_0989F5 `[DFT]Welcome, little girl.[N]Don't be afraid. I'm[N]very gentle.[FIN]After all,[N]I'm the Deity....[FIN][N][DLY:9].............[N][DLY:0][PAU:A]It's [PAU:A]...[N]It's you...Mint![FIN][TPL:4]And... and you![N][PAU:1E]Your evil continues!?[N]I'm embarrassed!![END]`

string_098A9B `[DFT][TPL:4]Are you trying to escape?![N]You coward![END]`