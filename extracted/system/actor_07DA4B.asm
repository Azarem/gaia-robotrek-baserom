---------------------------------------------

actor_07DA4B [
  actor < #00, #00, #60, #00, #00, {

  code_07DA50:
    COP [gate_flag] ( #$80B0 )

  loc_07DA54:
    COP [rng_tick]
    LDA $052A
    AND #$00FF
    CLC 
    ADC #$0078
    STA $0E
    COP [yield]
    COP [queue_sfx_2] ( #23 )
    LDA #$0078
    STA $30
    COP [camera_y_shake]
    BRA loc_07DA54
} >
]