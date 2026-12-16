---------------------------------------------

actor_09891C [
  actor < #00, #00, #69, #00, #00, {

  code_098921:
    COP [gate_flag] ( #$8093 )

  loc_098925:
    COP [mark_resume]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8092, &code_098934 )
    BRA loc_098925
} >
]

code_098934 {
    LDA #$2000
    TRB $06
    COP [set_anim_spd_vx] ( #06, #03, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #04, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #07, #03, #01 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09898C )
    COP [solid_on]
    COP [set_flag] ( #$0321 )
    COP [delay_frames] ( #$001E )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8002 )

  loc_098969:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_098978 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_098969
}

code_098978 {
    COP [solid_off]
    COP [set_anim_spd_vy] ( #04, #05, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8093 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_09898C `[DFT][TPL:4][NAM:0].[N]I think they're gone.[N][PAU:1E]But where are we?[END]`