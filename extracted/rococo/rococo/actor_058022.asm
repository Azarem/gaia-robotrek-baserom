---------------------------------------------

actor_058022 [
  actor < #00, #00, #69, #00, #01, {

  code_058027:
    COP [set_interact] ( &code_05802E )

  loc_05802B:
    COP [mark_resume]
    RTL 
} >
]

code_05802E {
    COP [queue_player_script] ( #01, &code_058034 )
    RTL 
}

code_058034 {
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [queue_sfx_3] ( #08 )
    COP [branch_if_flag] ( #$816B, &code_058059 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_05806C )
    COP [unmask_input] ( #$FF50 )
    LDA #$0100
    TSB $06
    BRA loc_05802B
}

code_058059 {
    COP [delay_frames] ( #$001E )
    COP [set_tile_at] ( #00, #$FD00 )
    COP [queue_sfx_2] ( #10 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_05806C `[DEF][PAL:2][DLY:7] .........[N][DLY:0] No one is home.[END]`