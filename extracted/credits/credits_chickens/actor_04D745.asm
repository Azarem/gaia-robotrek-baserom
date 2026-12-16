---------------------------------------------

actor_04D745 [
  actor < #00, #00, #48, #00, #00, {

  loc_04D74A:
    LDA $04
    LSR 
    AND #$0003
    CLC 
    ADC #$0004
    STA $7F000C, X
    STZ $10
    COP [mark_resume]
    COP [wait_anim_done]
    LDA $09C0
    BEQ loc_04D74A
    LDA #$2000
    TSB $06
    COP [mark_resume]
    LDA $09C0
    CMP #$0002
    BEQ loc_04D773
    RTL 

  loc_04D773:
    LDA #$2000
    TRB $06
    COP [teleport_xy_facing] ( #11, #06, #02 )
    COP [switch_param] ( #00, #06, &code_04D78D, &code_04D7B5, &code_04D7E1, &code_04D789 )
} >
]

code_04D789 {
    COP [delay_frames] ( #$00C0 )
}

code_04D78D {
    COP [spawn_render_child_offset_flags] ( @code_04D80D, #$0010, #$0000, #$0800 )

  loc_04D798:
    COP [walk_to_x] ( #0B, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D798

  loc_04D7A5:
    COP [walk_to_y] ( #08, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D7A5

  loc_04D7B2:
    COP [destroy_self]
    RTL 
}

code_04D7B5 {
    COP [delay_frames] ( #$0040 )
    COP [spawn_render_child_offset_flags] ( @code_04D80D, #$0010, #$0000, #$0800 )

  loc_04D7C4:
    COP [walk_to_x] ( #07, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D7C4

  loc_04D7D1:
    COP [walk_to_y] ( #04, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D7D1

  loc_04D7DE:
    COP [destroy_self]
    RTL 
}

code_04D7E1 {
    COP [delay_frames] ( #$0080 )
    COP [spawn_render_child_offset_flags] ( @code_04D80D, #$0010, #$0000, #$0800 )

  loc_04D7F0:
    COP [walk_to_x] ( #11, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D7F0

  loc_04D7FD:
    COP [walk_to_y] ( #0E, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D7FD

  loc_04D80A:
    COP [destroy_self]
    RTL 
}

code_04D80D {
    COP [load_spritemap] ( @spritemap_12C000, #01 )
    LDA $09C2
    STA $7F0002, X
    LDA $09C4
    STA $7F0000, X
    COP [set_sprite_nametable] ( #01 )

  loc_04D824:
    COP [walk_to_x] ( #07, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D824

  loc_04D831:
    COP [walk_to_y] ( #04, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_04D831

  loc_04D83E:
    COP [destroy_self]
    RTL 
}