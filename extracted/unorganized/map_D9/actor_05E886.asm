?INCLUDE 'chunk_018000'

---------------------------------------------

actor_05E886 [
  actor < #00, #00, #69, #00, #01, {

  code_05E88B:
    COP [set_interact] ( &code_05E892 )

  loc_05E88F:
    COP [mark_resume]
    RTL 
} >
]

code_05E892 {
    COP [branch_if_flags] ( #$10CA, #$00CB, &code_05E8AA )
    COP [branch_if_flag] ( #$80CE, &code_05E8A5 )
    COP [show_dialog] ( &string_05E8E5 )
    RTL 
}

code_05E8A5 {
    COP [show_dialog] ( &string_05E931 )
    RTL 
}

code_05E8AA {
    COP [queue_player_script] ( #09, &code_05E8B0 )
    RTL 
}

code_05E8B0 {
    COP [claim_id] ( #4F, &code_05E8DF )
    COP [show_dialog] ( &string_05E998 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_05E8D1
    RTL 

  loc_05E8D1:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [set_flag] ( #$80CB )
    COP [unmask_input] ( #$FF50 )
    BRA loc_05E88F
}

code_05E8DF {
    COP [show_dialog] ( &string_05E9AB )
    BRA loc_05E88F
}

string_05E8E5 `[DEF][PAL:2]Mayor's Schedule Today[N] AM: Breakfast with Rose[N] Lunch: Golf[N] PM: Guest at club[PAL:0][END]`

string_05E931 `[DEF][PAL:2][N] Mayor's Schedule Today[FIN]AM    : Rococo Social[N]        Meeting[N]Lunch : Development Conf.[N]PM    : Mufufu Club[PAL:0][END]`

string_05E998 `[DEF] [NAM:0] found the [PAL:2]Key[PAL:0]![N]`

string_05E9AB `[DEF] [NAM:0] found the [PAL:2]Key[PAL:0]![N] Your inventory's full.[END]`