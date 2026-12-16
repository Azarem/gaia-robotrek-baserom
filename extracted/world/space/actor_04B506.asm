---------------------------------------------

actor_04B506 [
  actor < #00, #00, #48, #00, #20, {

  code_04B50B:
    COP [set_sprite_priority] ( #30 )

  code_04B50E:
    LDA $0006, X
    ORA #$2000
    STA $0006, X
    COP [delay_frames] ( #$01F4 )
    COP [rng_tick]
    LDA $052A
    AND #$007F
    STA $0E
    COP [yield]
    COP [rng_tick]
    LDA $052A
    LDA $052A
    AND #$01FF
    STA $00
    LDA $052C
    AND #$01FF
    STA $02
    COP [init_anim_spritemap] ( #11, @spritemap_12B000 )
    COP [wait_anim_done]
    LDA $0006, X
    AND #$DFFF
    STA $0006, X
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    LDA $052E
    AND #$01FF
    STA $34
    LDA $0530
    AND #$01FF
    STA $36
    COP [setup_smooth_move] ( #11, #$FF04 )
    COP [exec_smooth_move]
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    JMP $&code_04B50E
} >
]