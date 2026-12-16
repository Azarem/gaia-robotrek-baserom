---------------------------------------------

actor_05F622 [
  actor < #00, #00, #69, #00, #01, {

  code_05F627:
    COP [gate_flag] ( #$834B )
    COP [set_interact] ( &code_05F632 )

  loc_05F62F:
    COP [mark_resume]
    RTL 
} >
]

code_05F632 {
    COP [queue_player_script] ( #09, &code_05F638 )
    RTL 
}

code_05F638 {
    COP [show_dialog] ( &string_05F63E )
    BRA loc_05F62F
}

string_05F63E `[DEF][PAL:2]"Beware! The tunnel is[N] dangerous! Do not enter![N][PAL:0][PAU:1E]      The Managementˮ[END]`