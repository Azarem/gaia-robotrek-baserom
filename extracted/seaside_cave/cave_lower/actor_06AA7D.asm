?INCLUDE 'actor_06AB39'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_06AA7D [
  actor < #00, #00, #49, #00, #00, {

  code_06AA82:
    COP [encounter_gate] ( #$0000, #$C041, @code_06AAA8, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [gate_flag] ( #$0031 )
    COP [solid_on]
    COP [set_interact] ( &code_06AACE )

  code_06AA9D:
    COP [wait_facing] ( &code_06AA9D )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_06AA9D
} >
]

code_06AAA8 {
    COP [solid_on]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0020 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [init_anim_spritemap] ( #05, @spritemap_128000 )
    COP [wait_anim_done]
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_06AACE {
    COP [show_dialog] ( &string_06AAEB )
    COP [set_interact] ( &code_06AAD7 )
    RTL 
}

code_06AAD7 {
    COP [show_dialog] ( &actor_06AB39.string_06ABC8 )
    COP [mask_input] ( #$FFF0 )
    LDA $0006, X
    ORA #$0201
    STA $0006, X
    COP [mark_resume]
    RTL 
}

string_06AAEB `[DEF]This is where[N]Meta Crab locks up[N]trespassers. Unauthorized[N]persons are forbidden![END]`