?BANK 07

?INCLUDE 'chunk_018000'

---------------------------------------------

actor_07B1E2 [
  actor < #00, #00, #69, #80, #00, {

  code_07B1E7:
    COP [set_interact] ( &code_07B1EE )

  loc_07B1EB:
    COP [yield]
    RTL 
} >
]

code_07B1EE {
    LDA #$0080
    STA $05F0
    COP [branch_if_flag] ( #$840B, &code_07B21D )
    COP [branch_if_level_ge] ( #50, &code_07B20B )
    COP [queue_player_script] ( #06, &code_07B205 )
    RTL 
}

code_07B205 {
    COP [show_dialog] ( &string_07B22F )
    BRA loc_07B1EB
}

code_07B20B {
    COP [queue_player_script] ( #07, &code_07B211 )
    RTL 
}

code_07B211 {
    COP [show_dialog] ( &string_07B27A )
    STZ $30
    COP [give_reward] ( #$C00B )
    BRA loc_07B1EB
}

code_07B21D {
    COP [queue_player_script] ( #06, &code_07B223 )
    RTL 
}

code_07B223 {
    LDA #$000B
    STA $05EE
    COP [show_dialog] ( &string_07B2AA )
    BRA loc_07B1EB
}

string_07B22F `[DEF] [NAM:0]  reads[N][PAL:2]"Inventor's Friend[N] Level [NUM:2,5F0]ˮ[PAL:0].[FIN] But it's hard[N] to understand.[END]`

string_07B27A `[DEF] [NAM:0] reads[N][PAL:2]"Inventor's Friend[N] Level [NUM:2,5F0]ˮ[PAL:0].[END]`

string_07B2AA `[DEF] [NAM:0] reads[N][PAL:2]"Inventor's Friend[N] Level [NUM:2,5F0]ˮ[PAL:0].[FIN][STR:@chunk_018000.string_01DA28][END]`