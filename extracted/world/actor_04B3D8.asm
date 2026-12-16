?INCLUDE 'chunk_008000'

---------------------------------------------

actor_04B3D8 [
  actor < #00, #00, #48, #00, #20, {

  code_04B3DD:
    COP [set_sprite_priority] ( #30 )
    LDA $22
    CLC 
    ADC #$0600
    JSL $@chunk_008000.code_00DC12
    BCC loc_04B3FB
    COP [init_anim_spritemap] ( #00, @spritemap_12B000 )
    COP [wait_anim_done]

  loc_04B3F4:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_04B3F4

  loc_04B3FB:
    COP [destroy_self]
    RTL 
} >
]