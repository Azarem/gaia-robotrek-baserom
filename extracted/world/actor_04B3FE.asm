---------------------------------------------

actor_04B3FE [
  actor < #00, #00, #48, #00, #10, {

  code_04B403:
    COP [set_sprite_priority] ( #30 )
    COP [init_anim_spritemap] ( #01, @spritemap_12B000 )
    COP [wait_anim_done]

  loc_04B40E:
    LDA $0006, X
    BIT #$4000
    BEQ loc_04B417
    RTL 

  loc_04B417:
    COP [delay_frames] ( #$00F0 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_04B40E
} >
]