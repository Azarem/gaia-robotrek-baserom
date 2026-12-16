?BANK 0C

?INCLUDE 'actor_0CBBA5'

---------------------------------------------

actor_0CCE92 [
  actor < #00, #00, #49, #80, #00, {

  code_0CCE97:
    COP [gate_flag] ( #$81A5 )
    COP [solid_on]
    COP [set_interact] ( &code_0CCF47 )

  code_0CCEA1:
    COP [branch_if_flag] ( #$8002, &code_0CCEDD )
    COP [wait_facing] ( &code_0CCEA1 )
    COP [wander_rect] ( #0F, #12, #00, #06 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0CCEA1

  code_0CCEB9:
    COP [camera_scroll] ( #00, #05, #00, #07 )
    COP [delay_frames] ( #$0064 )
    COP [show_dialog] ( &string_0CCF9E )
    COP [camera_return] ( #07 )
    COP [unmask_input] ( #$FF50 )
    LDA #$0100
    TSB $06
    COP [set_flag] ( #$0001 )
    COP [set_resume] ( @code_0CCEA1 )
    RTL 
} >
]

code_0CCEDD {
    COP [walk_to_y] ( #04, #01, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CCEDD

  loc_0CCEEA:
    COP [walk_to_x] ( #07, #01, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CCEEA

  loc_0CCEF7:
    COP [walk_to_y] ( #04, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CCEF7

  loc_0CCF04:
    COP [show_dialog] ( &string_0CCFD9 )
    COP [set_flag] ( #$8003 )
    COP [solid_on]

  loc_0CCF0E:
    COP [branch_if_flag] ( #$8005, &code_0CCF1B )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0CCF0E
}

code_0CCF1B {
    COP [walk_to_x] ( #0B, #11, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CCF1B

  loc_0CCF28:
    COP [walk_to_y] ( #08, #11, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CCF28

  loc_0CCF35:
    COP [walk_to_x] ( #0B, #11, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CCF35

  loc_0CCF42:
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

code_0CCF47 {
    COP [branch_if_companions] ( #$0002, &actor_0CBBA5.code_0CBC1D )
    COP [show_dialog] ( &string_0CCF64 )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8001 )
    COP [set_resume] ( @code_0CCEB9 )
    RTL 
}

string_0CCF64 `[DEF][TPL:4][NAM:0]![N][PAU:14]You came to save me?[FIN][PAU:14]You're reliable, not[N]like some people we know![END]`

string_0CCF9E `[DF2][TPL:3]Who are you talking to![N][PAU:1E]Soldiers were all around,[N]but the rescue worked![END]`

string_0CCFD9 `[DEF][TPL:4]What are you two doing![N]Quick, run![N]What if they come!?[END]`