---------------------------------------------

actor_05B643 [
  actor < #00, #00, #49, #00, #00, {

  code_05B648:
    COP [gate_flag] ( #$8131 )

  loc_05B64C:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_05B659 )
    BRA loc_05B64C
} >
]

code_05B659 {
    COP [walk_to_x] ( #07, #11, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_05B659

  loc_05B666:
    COP [walk_to_y] ( #04, #11, #2C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B666

  loc_05B673:
    COP [start_screen_effect] ( #03, #03, #01 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_05B6C6 )

  loc_05B685:
    COP [walk_to_y] ( #04, #11, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B685

  loc_05B692:
    COP [walk_to_y] ( #04, #11, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B692

  loc_05B69F:
    COP [walk_to_x] ( #07, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B69F

  loc_05B6AC:
    COP [walk_to_y] ( #04, #11, #36 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05B6AC

  loc_05B6B9:
    COP [set_flag] ( #$837E )
    COP [unmask_input] ( #$FF50 )
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

string_05B6C6 `[DEF][TPL:E]... Uhm...[N][PAU:3C]Please help us.[N][PAU:1E]We've tried everything.[FIN][NAM:0], meeting[N]you has been my[N][PAU:1E]first[PAU:1E] ray of hope.[N][PAU:1E]Please help us.[FIN]On [PAU:1E]Choco[N]we may meet again.[N][PAU:3C]Well, [PAU:1E]I'm looking[N][PAU:1E]forward to seeing you.[END]`