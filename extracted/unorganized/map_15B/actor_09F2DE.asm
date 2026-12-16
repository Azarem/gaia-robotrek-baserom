?BANK 09

---------------------------------------------

actor_09F2DE [
  actor < #00, #00, #49, #00, #00, {

  code_09F2E3:
    COP [gate_flag_expr] ( #$1122, #$8123 )
    COP [solid_on]
    COP [set_interact] ( &code_09F33B )

  code_09F2EF:
    COP [wait_facing] ( &code_09F2EF )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_09F2EF

  code_09F2FA:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09F3C0 )

  loc_09F303:
    COP [walk_to_y] ( #04, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09F303

  loc_09F310:
    COP [walk_to_x] ( #06, #02, #03 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09F310

  loc_09F31D:
    COP [set_tile_at] ( #00, #$FDFF )

  loc_09F322:
    COP [walk_to_y] ( #04, #01, #13 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09F322

  loc_09F32F:
    COP [set_tile_at] ( #00, #$FC03 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]

code_09F33B {
    COP [branch_if_companions] ( #$0002, &code_09F358 )
    COP [show_dialog] ( &string_09F35D )
    COP [set_flag] ( #$8123 )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_09F2FA )
    RTL 
}

code_09F358 {
    COP [show_dialog] ( &string_09F447 )
    RTL 
}

string_09F35D `[DEF][TPL:C][NAM:0]![N][PAU:14]Did you see Cookie?[N][PAU:14]Gateau's out of control.[FIN]Cookie and Rask are about[N]to take off in the[N]spaceship...[NXT]`

string_09F3C0 `[DEF]It's moving![N]Sorry, [NAM:0].[N]I'll go to the cockpit and[N]get Gateau's attention![FIN]We have 10 minutes![N]That's enough time to[N]start the engine to[N]return to the ground.[END]`

string_09F447 `[DEF][NAM:0]!?[N]This is no time to play[N]with that form!?[END]`

code_09F46A {
    COP [repeat_begin] ( #$0002 )
    COP [queue_sfx_2] ( #0C )
    COP [delay_frames] ( #$001E )
    COP [repeat_yield]
    COP [return]
}