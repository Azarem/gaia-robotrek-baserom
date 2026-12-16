?BANK 08

?INCLUDE 'actor_089B53'
?INCLUDE 'chunk_038000'

---------------------------------------------

actor_088000 [
  actor < #00, #00, #49, #00, #00, {

  code_088005:
    COP [encounter_gate] ( #$0000, #$C0D3, $000000, $000000 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [gate_flag] ( #$80CE )
    COP [set_flag] ( #$80C5 )
    COP [solid_on]
    COP [set_interact] ( &code_088034 )

  code_088024:
    COP [mark_resume]
    COP [combat_result_poll] ( #08 )
    COP [wait_facing] ( &code_088024 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_088024
} >
]

code_088034 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [branch_if_flag] ( #$834D, &code_088045 )
    COP [show_dialog] ( &string_088055 )
    RTL 
}

code_088045 {
    COP [show_dialog] ( &string_088090 )
    LDA $0006, X
    ORA #$0201
    STA $0006, X
    COP [mark_resume]
    RTL 
}

string_088055 `[DEF]Hackers have occupied the[N]Mayor's house. If you[N]don't want something bad[N]to happen, go away![END]`

string_088090 `[DEF]What?[PAU:1E] You beat[N]the other guard?[N][PAU:1E]I can't ignore that.[N]I will punish you![END]`