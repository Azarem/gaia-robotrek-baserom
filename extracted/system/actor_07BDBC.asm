---------------------------------------------

actor_07BDBC [
  actor < #00, #00, #68, #00, #20, {

  code_07BDC1:
    COP [set_sprite_priority] ( #30 )
    COP [adjust_pos_x] ( #$0008 )
    COP [adjust_pos_y] ( #$FFF8 )

  loc_07BDCC:
    COP [rng_tick]
    LDA $052A
    AND #$003F
    CLC 
    ADC #$001E
    STA $0E

  loc_07BDDA:
    COP [yield]
    LDA #$2000
    TRB $06
    COP [branch_if_flag] ( #$800F, &code_07BDF7 )
    LDA $0006, X
    BIT #$4000
    BEQ loc_07BDF0
    RTL 

  loc_07BDF0:
    COP [set_anim] ( #0F )
    COP [wait_anim_done]
    BRA loc_07BDDA
} >
]

code_07BDF7 {
    LDA #$2000
    TSB $06
    COP [wait_flag] ( #$800F )
    BRA loc_07BDCC
}