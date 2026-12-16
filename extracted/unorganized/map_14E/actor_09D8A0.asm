---------------------------------------------

actor_09D8A0 [
  actor < #0C, #00, #49, #00, #00, {

  code_09D8A5:
    COP [set_sprite_priority] ( #30 )
    COP [solid_on]

  code_09D8AA:
    COP [mark_resume]
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8002, &code_09D90A )
    COP [branch_if_flags] ( #$2003, #$0001, &code_09D8AA )
    COP [branch_if_flag] ( #$8001, &code_09D8DB )
    COP [branch_if_at_xy_facing] ( #07, #02, #00, &code_09D8CE )
    BRA code_09D8AA
} >
]

code_09D8CE {
    LDA $0008, X
    ORA #$2000
    STA $0008, X
    COP [set_flag] ( #$8001 )
}

code_09D8DB {
    COP [mask_input] ( #$FF50 )
    COP [solid_off]
    COP [repeat_begin] ( #$0010 )
    COP [solid_on_at] ( #01, #00 )
    COP [set_anim_vx] ( #0C, #01 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #FF, #00 )
    COP [repeat_yield]
    LDA $0008, X
    AND #$DFFF
    STA $0008, X
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8003 )
    COP [solid_on]
    BRA code_09D8AA
}

code_09D90A {
    COP [mask_input] ( #$FF50 )
    COP [solid_off]
    COP [repeat_begin] ( #$0010 )
    COP [solid_on_at] ( #FF, #00 )
    COP [set_anim_vx] ( #0C, #02 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #01, #00 )
    COP [repeat_yield]
    COP [solid_off]
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$0002 )
    COP [set_flag] ( #$0003 )
    COP [set_flag] ( #$0001 )
    COP [solid_on]
    JMP $&code_09D8AA
}