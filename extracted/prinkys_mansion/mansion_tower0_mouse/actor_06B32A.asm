---------------------------------------------

actor_06B32A [
  actor < #00, #00, #69, #00, #00, {

  code_06B32F:
    COP [branch_if_flag] ( #$8077, &code_06B379 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8003, &code_06B33E )
    RTL 
} >
]

code_06B33E {
    LDA #$2000
    TRB $06

  loc_06B343:
    COP [walk_to_x] ( #1F, #01, #27 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06B343

  loc_06B350:
    COP [walk_to_y] ( #1C, #01, #2A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06B350

  loc_06B35D:
    COP [walk_to_x] ( #1F, #01, #2B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06B35D

  loc_06B36A:
    COP [set_anim_spd] ( #1D, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8002 )
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_06B379 {
    LDA #$2000
    TRB $06
    COP [set_interact] ( &code_06B390 )
    COP [solid_on]

  code_06B384:
    COP [wait_facing_anim] ( #08, &code_06B384 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_06B384
}

code_06B390 {
    COP [branch_if_focus_id] ( #56, &code_06B39A )
    COP [show_dialog] ( &string_06B3AE )
    RTL 
}

code_06B39A {
    COP [branch_if_flag] ( #$8364, &code_06B3A9 )
    COP [show_dialog] ( &string_06B3BF )
    COP [set_flag] ( #$8181 )
    RTL 
}

code_06B3A9 {
    COP [show_dialog] ( &string_06B41C )
    RTL 
}

string_06B3AE `[DEF]Squeak! Squeak![END]`

string_06B3BF `[DEF]Thank you! Squeak! In[N]exchange, I'll tell you[N]something. Squeak![FIN]Take a good look at the[N]left-hand wall. Squeak![END]`

string_06B41C `[DEF]These dolls can't[N][PAL:2]beat mice[PAL:0]. Squeak![N]But all of the humans have[N]turned into dolls! Squeak![FIN][PAL:2]Below the Clock Tower[N][PAL:0]the Prince of Dolls[N]is turning humans[N]into dolls.[FIN]Mama told me. Squeak![END]`