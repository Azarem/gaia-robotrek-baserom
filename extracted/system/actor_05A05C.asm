---------------------------------------------

actor_05A05C [
  actor < #00, #00, #49, #00, #00, {

  code_05A061:
    COP [gate_flag] ( #$8070 )
    COP [npc_spawn_gate]
    COP [solid_on]
    COP [set_interact] ( &code_05A083 )

  code_05A06D:
    COP [mark_resume]
    LDA $0006, X
    BIT #$4000
    BEQ loc_05A078
    RTL 

  loc_05A078:
    COP [wait_facing] ( &code_05A06D )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05A06D
} >
]

code_05A083 {
    COP [branch_if_flag] ( #$8018, &code_05A08E )
    COP [show_dialog] ( &string_05A093 )
    RTL 
}

code_05A08E {
    COP [show_dialog] ( &string_05A0AE )
    RTL 
}

string_05A093 `[DEF].........[N][PAU:3C]......Sigh..[N][END]`

string_05A0AE `[DEF]What? [PAU:A]If I have a problem.[N]Ha ha. I know it's hard[N]for you. Thanks.[END]`