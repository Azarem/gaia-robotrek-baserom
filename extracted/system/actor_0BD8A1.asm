?BANK 0B

?INCLUDE 'actor_0BD8F4'
?INCLUDE 'chunk_048000'
?INCLUDE 'chunk_0B8000'
?INCLUDE 'unk21_0BB58F'

---------------------------------------------

actor_0BD8A1 [
  actor < #00, #00, #44, #00, #00, {

  code_0BD8A6:
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDF3E )
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDFFB )
    COP [spawn_render_child] ( @chunk_0B8000.code_0BE135 )
    COP [gate_flag] ( #$832A )
    COP [gate_flag] ( #$832B )
    COP [gate_map] ( #$0162 )
    COP [gate_map] ( #$0163 )
    COP [spawn_render_child] ( @chunk_048000.code_04B58B )
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE4C )
    COP [load_bitmap] ( $7FD000 )
    COP [solid_on]
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB5A9 )

  code_0BD8DA:
    COP [mark_resume]
    LDA #$2000
    TSB $06
    COP [wait_flag] ( #$8321 )
    LDA #$2000
    TRB $06
    STX $0EEE
    COP [dispatch_pad] ( &code_0BD8DA )
    JMP $&actor_0BD8F4.code_0BD937
} >
]