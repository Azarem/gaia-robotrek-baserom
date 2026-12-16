---------------------------------------------

actor_04B422 [
  actor < #00, #00, #48, #00, #20, {

  code_04B427:
    COP [set_sprite_priority] ( #30 )

  loc_04B42A:
    LDA $0006, X
    ORA #$2000
    STA $0006, X
    COP [delay_frames] ( #$00FA )
    COP [rng_tick]
    LDA $052A
    AND #$007F
    STA $0E
    COP [yield]
    COP [rng_tick]
    LDA $052A
    LSR 
    BCC loc_04B456
    AND #$0030
    CLC 
    ADC $0BA8
    STA $02
    BRA loc_04B463

  loc_04B456:
    AND #$0030
    PHA 
    LDA $0BA8
    SEC 
    SBC $01, S
    STA $02
    PLA 

  loc_04B463:
    LDA $0812
    CLC 
    ADC #$0140
    STA $00
    COP [load_spritemap] ( @spritemap_12B000, #00 )
    LDA $0006, X
    AND #$DFFF
    STA $0006, X

  loc_04B47B:
    COP [set_anim_vx] ( #02, #14 )
    COP [wait_anim_done]
    LDA $00
    BMI loc_04B42A
    CMP $0812
    BCS loc_04B47B
    LDA $0006, X
    BIT #$4000
    BEQ loc_04B47B
    BRA loc_04B42A
} >
]