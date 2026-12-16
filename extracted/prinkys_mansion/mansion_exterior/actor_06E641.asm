?INCLUDE 'chunk_018000'

---------------------------------------------

actor_06E641 [
  actor < #00, #00, #69, #00, #01, {

  code_06E646:
    COP [gate_flag] ( #$806F )
    COP [set_interact] ( &code_06E651 )

  loc_06E64E:
    COP [mark_resume]
    RTL 
} >
]

code_06E651 {
    COP [branch_if_flag] ( #$806E, &code_06E65D )
    COP [queue_player_script] ( #09, #$0000 )
    RTL 
}

code_06E65D {
    COP [queue_player_script] ( #09, &code_06E663 )
    RTL 
}

code_06E663 {
    COP [claim_id] ( #4F, &code_06E69B )
    COP [show_dialog] ( &string_06E6A1 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_06E684
    RTL 

  loc_06E684:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$806F )
    COP [unmask_input] ( #$FF50 )
    COP [set_resume] ( @code_06E646 )
    RTL 
}

code_06E69B {
    COP [show_dialog] ( &string_06E6B1 )
    BRA loc_06E64E
}

string_06E6A1 `[DEF] [NAM:0] found [PAL:2]Key[PAL:0]!`

string_06E6B1 `[DEF] [NAM:0] found the [PAL:2]Key[PAL:0]![N][PAU:3C] Your inventory's full.[END]`