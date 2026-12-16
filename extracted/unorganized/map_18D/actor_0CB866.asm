?BANK 0C

?INCLUDE 'chunk_038000'
?INCLUDE 'chunk_08D15C'

---------------------------------------------

actor_0CB866 [
  actor < #00, #00, #49, #00, #00, {

  code_0CB86B:
    COP [encounter_gate] ( #$0000, #$C155, $000000, @code_0CB87C )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
} >
]

code_0CB87C {
    COP [set_interact] ( &code_0CB890 )
    COP [solid_on]

  code_0CB882:
    COP [combat_result_poll] ( #08 )
    COP [wait_facing] ( &code_0CB882 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0CB882
}

code_0CB890 {
    COP [branch_if_companions] ( #$0002, &code_0CB8B8 )
    COP [branch_if_flag] ( #$8156, &code_0CB8AC )
    COP [show_dialog] ( &string_0CB8BD )
    COP [set_flag] ( #$8156 )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
}

code_0CB8AC {
    COP [show_dialog] ( &string_0CB8EC )
    LDA #$0201
    TSB $06
    COP [mark_resume]
    RTL 
}

code_0CB8B8 {
    COP [show_dialog_bank8] ( &chunk_08D15C.string_08E52F )
    RTL 
}

string_0CB8BD `[DEF]It's the intruder[N]that was announced![N]I'll take you to[N]the Ruler![END]`

string_0CB8EC `[DEF]Still want to fight?[N]I like your nerve![N]Come on![END]`