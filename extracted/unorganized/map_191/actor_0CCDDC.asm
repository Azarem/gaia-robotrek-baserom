---------------------------------------------

actor_0CCDDC [
  actor < #00, #00, #49, #80, #00, {

  code_0CCDE1:
    COP [gate_flag] ( #$81A5 )
    COP [solid_on]
    COP [set_interact] ( &code_0CCE35 )

  code_0CCDEB:
    COP [branch_if_flag] ( #$8006, &code_0CCE09 )
    COP [branch_if_flag] ( #$8001, &code_0CCE02 )
    COP [wait_facing] ( &code_0CCDEB )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0CCDEB
} >
]

code_0CCE02 {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_0CCDEB
}

code_0CCE09 {
    COP [walk_to_x] ( #14, #11, #1A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CCE09

  loc_0CCE16:
    COP [walk_to_y] ( #11, #11, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CCE16

  loc_0CCE23:
    COP [walk_to_x] ( #14, #11, #0E )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CCE23

  loc_0CCE30:
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_0CCE35 {
    COP [branch_if_companions] ( #$0002, &code_0CCE48 )
    COP [set_flag] ( #$8002 )
    COP [show_dialog] ( &string_0CCE4D )
    COP [mask_input] ( #$FF50 )
    RTL 
}

code_0CCE48 {
    COP [show_dialog] ( &string_0CCE72 )
    RTL 
}

string_0CCE4D `[DEF][TPL:3]No way.[N]Why am I involved[N]in this!![END]`

string_0CCE72 `[DEF]You're [NAM:0], right?[N]Why are you so relaxed?[END]`