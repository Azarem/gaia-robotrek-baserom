---------------------------------------------

actor_05D3B7 [
  actor < #00, #00, #69, #00, #01, {

  code_05D3BC:
    COP [gate_flag] ( #$00C0 )
    COP [set_interact] ( &code_05D3C8 )

  loc_05D3C4:
    COP [yield]
    BRA loc_05D3C4
} >
]

code_05D3C8 {
    COP [queue_player_script] ( #09, &code_05D3CE )
    RTL 
}

code_05D3CE {
    COP [show_dialog] ( &string_05D3D4 )
    BRA loc_05D3C4
}

string_05D3D4 `[DEF] There's something[N] written on the wall.[FIN][PAL:2] If I was a mouse[N] I could run when[N] the police come...[N] It's tough to be human.[PAL:0][END]`