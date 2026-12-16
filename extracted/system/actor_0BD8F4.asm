?BANK 0B

?INCLUDE 'chunk_0B8000'
?INCLUDE 'unk21_0BB58F'

---------------------------------------------

actor_0BD8F4 [
  actor < #00, #00, #44, #00, #00, {

  code_0BD8F9:
    COP [load_bitmap] ( $7FD000 )
    LDA $22
    BEQ loc_0BD907
    COP [spawn_render_child] ( @chunk_0B8000.code_0BF123 )

  loc_0BD907:
    COP [spawn_actor_child] ( @chunk_0B8000.code_0BDCE0 )
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE4C )
    COP [gosub] ( &chunk_0B8000.code_0BDB72 )
    COP [solid_on]
    COP [install_pad_profile] ( &unk21_0BB58F.unk21_0BB5C3 )
    COP [yield]

  code_0BD91D:
    COP [mark_resume]
    LDA #$2000
    TSB $06
    COP [wait_flag] ( #$8321 )
    LDA #$2000
    TRB $06
    STX $0EEE
    COP [dispatch_pad] ( &code_0BD91D )
    JMP $&code_0BD937
} >
]

code_0BD937 {
    COP [solid_on]
    LDA $0BC0
    BNE loc_0BD985
    COP [sample_tile_at] ( #00, #00 )
    COP [move_response_idle] ( #FF )
    LDA $30
    STA $0BAC
    CMP #$000B
    BEQ loc_0BD964
    CMP #$0002
    BEQ loc_0BD96B
    CMP #$0007
    BEQ loc_0BD973
    CMP #$0006
    BEQ loc_0BD973
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [return]

  loc_0BD964:
    COP [set_anim] ( #11 )
    COP [wait_anim_done]
    COP [return]

  loc_0BD96B:
    COP [solid_off]
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [return]

  loc_0BD973:
    COP [solid_off]
    COP [queue_sfx_3] ( #0B )
    COP [set_anim] ( #15 )
    COP [wait_anim_done]
    COP [set_flag] ( #$800C )
    COP [yield]
    COP [return]

  loc_0BD985:
    LDA $0BC6
    ORA $0BC8
    BEQ loc_0BD98F
    COP [solid_off]

  loc_0BD98F:
    LDA $0BC0
    AND #$7FFF
    STA $7F000C, X
    STZ $10
    LDA $0BC2
    STA $0C
    LDA $0BC4
    STA $12
    LDA $0BC6
    STA $1C
    LDA $0BC8
    STA $1E
    STZ $0BC0
    COP [mark_resume]
    COP [wait_anim_frames]
    COP [solid_on]
    COP [return]
}