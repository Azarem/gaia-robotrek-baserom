?INCLUDE 'chunk_008000'

---------------------------------------------

actor_04BA77 [
  actor < #00, #00, #68, #00, #00, {

  code_04BA7C:
    COP [spawn_render_child_flags] ( @code_04BA9F, #$2800 )
    PHX 
    LDX #$0014
    LDY #$&chunk_008000.code_008C67
    JSL $@chunk_008000.code_008277
    PLX 
    COP [mark_resume]
    SEP #$20
    PHX 
    LDX #$0014
    JSL $@chunk_008000.code_008223
    PLX 
    REP #$20
    RTL 
} >
]

code_04BA9F {
    COP [spawn_child] ( #18, #00 )
    COP [child_wait]
    COP [delay_frames] ( #$0020 )
    COP [set_velocity_x] ( #00 )
    LDA $1C
    STA $084C
    COP [delay_frames] ( #$0010 )
    COP [set_velocity_x] ( #15 )
    LDA $1C
    STA $084C
    COP [spawn_child] ( #18, #00 )
    COP [child_wait]
    COP [set_velocity_x] ( #00 )
    LDA $1C
    STA $084C
    COP [delay_frames] ( #$0020 )
    COP [set_velocity_x] ( #16 )
    LDA $1C
    STA $084C
    COP [yield_to_delay] ( @code_04BA9F, #$0004 )
}