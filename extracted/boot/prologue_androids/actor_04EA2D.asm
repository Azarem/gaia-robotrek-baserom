?INCLUDE 'chunk_0B8000'

!W12SEL                         2123
!WH1                            2127
!WBGLOG                         212A

---------------------------------------------

actor_04EA2D [
  actor < #00, #00, #60, #00, #00, {

  code_04EA32:
    SEP #$20
    LDA #$F0
    STA $W12SEL
    LDA #$04
    STA $WBGLOG
    LDA #$00
    STA $WH1
    REP #$20
    COP [spawn_render_child_flags] ( @code_04EA7A, #$2800 )
    COP [spawn_render_child_flags] ( @code_04EA8A, #$2800 )
    COP [spawn_render_child] ( @chunk_0B8000.code_0BDE9F )
    STX $0EF2
    COP [delay_frames] ( #$0010 )
    COP [show_dialog] ( &string_04EAC1 )
    COP [delay_frames] ( #$00C8 )
    COP [show_dialog] ( &string_04EB07 )
    COP [delay_frames] ( #$00B4 )
    COP [request_map] ( #$0009, #01, #00, #00, #00 )
    COP [mark_resume]
    RTL 
} >
]

code_04EA7A {
    COP [spawn_child_w] ( #30, #03, #00 )
    COP [child_wait]
    COP [spawn_child_w] ( #31, #04, #00 )
    COP [child_wait]
    BRA code_04EA7A
}

code_04EA8A {
    COP [delay_frames] ( #$003C )
    SEP #$20
    LDA #$50
    STA $WH1
    REP #$20
    COP [delay_frames] ( #$0078 )
    SEP #$20
    LDA #$80
    STA $WH1
    REP #$20
    COP [delay_frames] ( #$0078 )
    SEP #$20
    LDA #$B0
    STA $WH1
    REP #$20
    COP [delay_frames] ( #$0078 )
    SEP #$20
    LDA #$FF
    STA $WH1
    REP #$20
    COP [destroy_self]
    RTL 
}

string_04EAC1 `[POS:4,13][BOX:D,3,FF][DLY:6][SFX:0]Then androids created[N]by them appeared, [N]and anxiety mounted...[ESC]`

string_04EB07 `[CLR][DLY:6][SFX:0]No one knows where[N]they are from,[N]or why they came...`