?INCLUDE 'chunk_048000'

---------------------------------------------

actor_07DF95 [
  actor < #00, #00, #68, #00, #20, {

  code_07DF9A:
    COP [gate_flag_expr] ( #$10B0, #$80B9 )
    COP [set_sprite_priority] ( #30 )
    COP [delay_frames] ( #$000A )
    COP [repeat_begin] ( #$000C )
    COP [spawn_render_child] ( @code_07DFC7 )
    COP [rng_tick]
    LDA $052A
    AND #$001F
    CLC 
    ADC #$0008
    STA $0E
    COP [repeat_yield]
    COP [set_flag] ( #$8002 )
    COP [destroy_self]
    RTL 
} >
]

code_07DFC7 {
    LDA #$0800
    STA $06
    LDA #$0000
    STA $08
    LDA $052C
    AND #$0003
    ASL 
    ASL 
    ASL 
    ASL 
    CLC 
    ADC $00
    STA $00
    COP [set_anim_spd_vy] ( #0D, #10, #05 )
    COP [wait_anim_frames]
    COP [goto_far] ( @chunk_048000.code_04BEDE )
}