?BANK 0B

?INCLUDE 'chunk_008000'
?INCLUDE 'chunk_018000'
?INCLUDE 'chunk_0B8000'

---------------------------------------------

actor_0B8000 [
  actor < #01, #00, #49, #A0, #00, {

  code_0B8005:
    COP [set_interact] ( &code_0B8031 )
    COP [spawn_render_child_offset_flags] ( @chunk_0B8000.code_0BCC16, #$FFD0, #$FFE0, #$0800 )
    COP [spawn_render_child_offset_flags] ( @chunk_0B8000.code_0BCC1E, #$FFB0, #$0000, #$0800 )
    COP [spawn_render_child_offset_flags] ( @chunk_0B8000.code_0BCC1E, #$FFB0, #$0020, #$0800 )

  loc_0B802A:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0B802A
} >
]

code_0B8031 {
    COP [branch_if_companions] ( #$0002, &code_0B8066 )
    LDA $0ECE
    BNE loc_0B8065
    INC $0ECE
    SEP #$20
    PHX 
    LDX #$0010
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    COP [set_focus_id] ( #FA )
    COP [spawn_render_child_flags] ( @chunk_0B8000.code_0B9CF5, #$A000 )
    PHX 
    TYX 
    LDA $0812
    STA $0000, X
    LDA $0816
    STA $0002, X
    PLX 

  loc_0B8065:
    RTL 
}

code_0B8066 {
    COP [show_dialog_now] ( &chunk_018000.string_01D215 )
    RTL 
}