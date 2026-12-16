?INCLUDE 'chunk_048000'

---------------------------------------------

actor_068000 [
  actor < #00, #00, #68, #00, #20, {

  code_068005:
    COP [set_sprite_priority] ( #30 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$800A, &code_068011 )
    RTL 
} >
]

code_068011 {
    COP [queue_sfx_3] ( #23 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8009, &code_06801D )
    RTL 
}

code_06801D {
    COP [repeat_begin] ( #$0008 )
    COP [spawn_render_child] ( @code_06803C )
    COP [rng_tick]
    LDA $052A
    AND #$001F
    CLC 
    ADC #$0008
    STA $0E
    COP [queue_sfx_3] ( #13 )
    COP [repeat_yield]
    COP [destroy_self]
    RTL 
}

code_06803C {
    LDA #$0800
    STA $06
    LDA #$0000
    STA $08
    COP [adjust_pos_x] ( #$0008 )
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