---------------------------------------------

actor_05899B [
  actor < #00, #00, #68, #00, #20, {

  code_0589A0:
    COP [set_sprite_priority] ( #30 )

  loc_0589A3:
    COP [rng_tick]
    LDA $052A
    AND #$003F
    CLC 
    ADC #$001E
    STA $0E

  loc_0589B1:
    COP [yield]
    LDA #$2000
    TRB $06
    COP [branch_if_flag] ( #$800F, &code_0589CE )
    LDA $0006, X
    BIT #$4000
    BEQ loc_0589C7
    RTL 

  loc_0589C7:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0589B1
} >
]

code_0589CE {
    LDA #$2000
    TSB $06
    COP [wait_flag] ( #$800F )
    BRA loc_0589A3
}