---------------------------------------------

actor_07F14A [
  actor < #0E, #00, #48, #00, #20, {

  code_07F14F:
    COP [set_sprite_priority] ( #30 )
    COP [rng_tick]
    LDA $052A
    AND #$0007
    STA $0E

  loc_07F15C:
    COP [set_anim] ( #0E )
    COP [wait_anim_done]
    BRA loc_07F15C
} >
]