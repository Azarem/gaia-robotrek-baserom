---------------------------------------------

actor_0CB1C4 [
  actor < #00, #00, #69, #00, #01, {

  code_0CB1C9:
    COP [set_interact] ( &code_0CB1F1 )
    COP [branch_if_flag] ( #$019E, &code_0CB1EA )

  loc_0CB1D3:
    COP [mark_resume]
    COP [branch_if_flag] ( #$819E, &code_0CB1DC )
    RTL 
} >
]

code_0CB1DC {
    COP [set_tile_at] ( #00, #$F000 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$019E, &code_0CB1EA )
    RTL 
}

code_0CB1EA {
    COP [set_tile_at] ( #00, #$F100 )
    BRA loc_0CB1D3
}

code_0CB1F1 {
    COP [queue_player_script] ( #01, &code_0CB1F7 )
    RTL 
}

code_0CB1F7 {
    COP [branch_if_flag] ( #$819E, &code_0CB20B )
    COP [set_flag] ( #$819E )
    COP [queue_sfx_2] ( #0F )
    COP [set_tile_at] ( #00, #$F000 )
    BRA loc_0CB1D3
}

code_0CB20B {
    COP [set_flag] ( #$019E )
    COP [queue_sfx_2] ( #0F )
    COP [set_tile_at] ( #00, #$F100 )
    BRA loc_0CB1D3
}