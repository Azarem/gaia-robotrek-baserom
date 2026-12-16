?BANK 09

?INCLUDE 'chunk_018000'

---------------------------------------------

actor_09B22A [
  actor < #00, #00, #69, #00, #01, {

  code_09B22F:
    COP [gate_flag] ( #$00BA )
    COP [set_interact] ( &code_09B244 )
    STZ $22

  code_09B239:
    COP [wait_flag] ( #$00B0 )
    COP [set_interact] ( #$0000 )
    COP [mark_resume]
    RTL 
} >
]

code_09B244 {
    COP [branch_if_companions] ( #$0002, &code_09B264 )
    COP [queue_player_script] ( #01, &code_09B239 )
    COP [queue_sfx_3] ( #0F )
    COP [set_flag] ( #$0001 )
    INC $22
    LDA $22
    CMP #$0003
    BNE loc_09B263
    COP [set_flag] ( #$8001 )

  loc_09B263:
    RTL 
}

code_09B264 {
    COP [show_dialog_now] ( &chunk_018000.string_01D215 )
    RTL 
}