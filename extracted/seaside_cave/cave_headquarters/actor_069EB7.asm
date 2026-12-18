?BANK 06

---------------------------------------------

actor_069EB7 [
  actor < #00, #00, #69, #80, #00, {

  code_069EBC:
    COP [gate_flag] ( #$8031 )
    COP [set_interact] ( &code_069EC7 )

  code_069EC4:
    COP [mark_resume]
    RTL 
} >
]

code_069EC7 {
    COP [queue_player_script] ( #01, &code_069ECD )
    RTL 
}

code_069ECD {
    COP [queue_sfx_3] ( #0F )
    COP [branch_if_flag] ( #$850E, &code_069EC4 )
    COP [branch_if_flags] ( #$4007, #$002D, &code_069F18 )
    COP [branch_if_flag] ( #$8005, &code_069F0E )
    COP [branch_if_flag] ( #$8003, &code_069F04 )
    COP [branch_if_flag] ( #$8002, &code_069EFA )
    COP [show_dialog] ( &string_069F22 )
    COP [set_flag] ( #$8002 )
    BRA code_069EC4
}

code_069EFA {
    COP [show_dialog] ( &string_069F3E )
    COP [set_flag] ( #$8003 )
    BRA code_069EC4
}

code_069F04 {
    COP [show_dialog] ( &string_069F60 )
    COP [set_flag] ( #$8005 )
    BRA code_069EC4
}

code_069F0E {
    COP [show_dialog] ( &string_069F88 )
    COP [set_flag] ( #$8007 )
    BRA code_069EC4
}

code_069F18 {
    COP [show_dialog] ( &string_069FAD )
    COP [set_flag] ( #$802D )
    BRA code_069EC4
}

string_069F22 `[PAU:1E][DEF]Hmmmm...[N]That feels good...[END]`

string_069F3E `[PAU:1E][DEF]Uh-h-mmmmmm[N]Aaaaaaahh[N]Just right![END]`

string_069F60 `[PAU:1E][DEF]Oh, no...[N]You raised it a little[N]too much![END]`

string_069F88 `[PAU:1E][DEF]Uh-h-mmmmmm[N]A little more.[N]Stop------![END]`

string_069FAD `[PAU:1E][DEF].........[END]`