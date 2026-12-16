!COLDATA                        2132

---------------------------------------------

actor_06DA4D [
  actor < #00, #00, #69, #00, #00, {

  code_06DA52:
    COP [gate_flag] ( #$8058 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0064 )
    COP [spawn_actor_head] ( @code_06DA9A, #$2800 )
    COP [repeat_begin] ( #$0034 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA #$2000
    TRB $06
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_06DAE0 )
    COP [set_anim_spd_vy] ( #05, #03, #12 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8058 )
    COP [destroy_self]
    RTL 
} >
]

code_06DA9A {
    LDA #$00FF
    STA $30
    LDA #$0002
    STA $32
    STX $0880
    COP [repeat_begin] ( #$000A )
    SEP #$20
    LDA $30
    SEC 
    SBC #$03
    STA $30
    STA $COLDATA
    REP #$20
    LDA $32
    CLC 
    ADC #$0005
    STA $32
    STA $087E
    COP [delay_frames] ( #$0014 )
    COP [repeat_yield]
    SEP #$20
    LDA #$E0
    STA $COLDATA
    REP #$20
    LDA #$003F
    STA $087E
    COP [set_flag] ( #$8005 )
    COP [destroy_self]
    RTL 
}

string_06DAE0 `[DF2]Come in, come in.[N]No, [PAU:1E]I was sure that[N]you would come.[FIN]Oh, I almost forgot.[N]My name is [PAL:2]Igor[PAL:0],[N][PAU:14]I'm in charge here.[N][PAL:2]Prinky[PAL:0] is my boss.[FIN]You're probably tired.[N]I'll prepare a room for[N]you to rest.[N]This way, please.[END]`