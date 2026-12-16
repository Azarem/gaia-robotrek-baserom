?INCLUDE 'chunk_048000'

!TM                             212C

---------------------------------------------

actor_04E38A [
  actor < #03, #00, #48, #00, #20, {

  code_04E38F:
    LDA $0816
    CMP #$0200
    BCS loc_04E398
    RTL 

  loc_04E398:
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd_vxy] ( #03, #03, #04, #15 )
    COP [wait_anim_frames]
    COP [set_anim_vxy] ( #03, #02, #15 )
    COP [wait_anim_done]
    COP [set_anim_vxy] ( #03, #12, #13 )
    COP [wait_anim_done]
    LDA #$2000
    TSB $06
    COP [delay_frames] ( #$0040 )
    LDA #$2000
    TRB $06
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0078 )
    COP [gosub_far] ( @chunk_048000.code_04BF14 )
    COP [spawn_render_child_xy] ( @code_04E3F3, #$0080, #$0270 )
    SEP #$20
    LDA #$10
    STA $TM
    REP #$20
    LDA #$0000
    STA $7E3800
    STA $7E3820
    COP [gosub_far] ( @chunk_048000.code_04BF32 )
    COP [destroy_self]
    RTL 
} >
]

code_04E3F3 {
    LDA #$0800
    STA $06
    LDA #$2000
    STA $08
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0040 )
    COP [spawn_child_w] ( #4D, #02, #00 )
    COP [child_wait]
    COP [spawn_child] ( #4E, #00 )
    COP [child_wait]
    COP [delay_frames] ( #$0230 )
    COP [request_map] ( #$00BE, #01, #01, #00, #00 )
    COP [mark_resume]
    COP [set_flag] ( #$032D )
    RTL 
}