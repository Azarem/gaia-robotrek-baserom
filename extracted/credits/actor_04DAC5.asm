---------------------------------------------

actor_04DAC5 [
  actor < #00, #00, #48, #00, #00, {

  code_04DACA:
    COP [set_sprite_priority] ( #30 )
    COP [switch_param] ( #00, #06, &code_04DAF1, &code_04DAF8, &code_04DAFF, &code_04DB06 )

  loc_04DAD9:
    COP [rng_tick]
    LDA $052A
    AND #$0003
    CLC 
    ADC #$0004
    STA $7F000C, X
    STZ $10
    COP [mark_resume]
    COP [wait_anim_done]
    BRA loc_04DAD9
} >
]

code_04DAF1 {
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_04DAF1
}

code_04DAF8 {
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_04DAF8
}

code_04DAFF {
    COP [set_anim] ( #06 )
    COP [wait_anim_done]
    BRA code_04DAFF
}

code_04DB06 {
    COP [set_anim] ( #07 )
    COP [wait_anim_done]
    BRA code_04DB06
}