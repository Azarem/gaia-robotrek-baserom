---------------------------------------------

actor_04E438 [
  actor < #00, #00, #68, #00, #00, {

  code_04E43D:
    LDA $00
    SEC 
    SBC #$0008
    STA $34
    LDA $02
    SEC 
    SBC #$0010
    STA $36
    LDA $09C0
    BNE loc_04E453
    RTL 

  loc_04E453:
    COP [repeat_begin] ( #$0020 )
    PHX 
    COP [spawn_render_child_flags] ( @code_04E492, #$0800 )
    TYX 
    COP [rng_tick]
    LDA $052A
    AND #$001F
    CLC 
    ADC $34
    STA $0000, X
    COP [rng_tick]
    LDA $052A
    AND #$001F
    CLC 
    ADC $36
    STA $0002, X
    PLX 
    LDA $052A
    LSR 
    BCS loc_04E486
    COP [queue_sfx_3] ( #13 )

  loc_04E486:
    COP [delay_frames] ( #$0004 )
    COP [repeat_yield]
    COP [queue_sfx_3] ( #2C )
    COP [destroy_self]
    RTL 
} >
]

code_04E492 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [destroy_self]
    RTL 
}