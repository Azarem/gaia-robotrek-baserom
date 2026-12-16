---------------------------------------------

actor_0CCB41 [
  actor < #01, #00, #49, #00, #00, {

  code_0CCB46:
    COP [gate_flag] ( #$814A )

  code_0CCB4A:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$014A, &code_0CCB4A )
    COP [branch_if_in_rect] ( #00, #$0706, #$0708, &code_0CCB60 )
    BRA code_0CCB4A
} >
]

code_0CCB60 {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0CCB9C )
    COP [delay_frames] ( #$001E )

  loc_0CCB6C:
    COP [walk_to_y] ( #04, #11, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CCB6C

  loc_0CCB79:
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0CCBBA )
    COP [set_flag] ( #$800A )

  loc_0CCB85:
    COP [branch_if_flag] ( #$8001, &code_0CCB92 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0CCB85
}

code_0CCB92 {
    COP [set_anim_spd_vy] ( #01, #30, #01 )
    COP [wait_anim_frames]
    COP [destroy_self]
    RTL 
}

string_0CCB9C `[POS:3,16][BOX:D,1,0]Prince, [PAU:14]you're through...[END]`

string_0CCBBA `[DFT][TPL:D]Hey, [NAM:0], you say?[FIN]It's been a long time.[N]We meet again after[N]hundreds of years.[FIN]The Time Slip sent the[N]ship into the future.[N][PAU:14]But it gave me the power[N]to build this Fortress.[FIN]I'm impressed that[N]you got this far.[N]But this is the end.[END]`