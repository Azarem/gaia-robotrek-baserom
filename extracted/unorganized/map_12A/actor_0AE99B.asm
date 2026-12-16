---------------------------------------------

actor_0AE99B [
  actor < #00, #00, #49, #00, #00, {

  code_0AE9A0:
    COP [gate_flag] ( #$80F8 )
    COP [set_interact] ( &code_0AE9D2 )
    COP [solid_on]

  code_0AE9AA:
    COP [branch_if_flag] ( #$8001, &code_0AE9BB )
    COP [wait_facing] ( &code_0AE9AA )
    COP [set_anim] ( #16 )
    COP [wait_anim_done]
    BRA code_0AE9AA
} >
]

code_0AE9BB {
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0AE9BF:
    COP [mark_resume]
    COP [follower_step_anim] ( #08, #00, #1D, #$0000 )
    COP [wait_anim_frames]
    BRA loc_0AE9BF

  loc_0AE9CC:
    CMP ($E9)
    COP [solid_on]
    BRA code_0AE9AA
}

code_0AE9D2 {
    COP [show_dialog] ( &string_0AE9D7 )
    RTL 
}

string_0AE9D7 `[DEF]Oh...[PAU:1E] Listen.[N]Dr.G blamed me for[N]his getting lost![N][PAU:1E]Sniff![PAU:1E] Poor me![END]`