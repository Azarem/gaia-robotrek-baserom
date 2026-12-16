---------------------------------------------

actor_0CD007 [
  actor < #00, #00, #69, #00, #00, {

  code_0CD00C:
    COP [gate_flag] ( #$81A5 )

  loc_0CD010:
    COP [branch_if_flag] ( #$8003, &code_0CD01D )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA loc_0CD010
} >
]

code_0CD01D {
    COP [mask_input] ( #$FF50 )
    LDA #$2000
    TRB $06

  loc_0CD026:
    COP [walk_to_x] ( #07, #11, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD026

  loc_0CD033:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [start_screen_effect] ( #00, #00, #01 )
    COP [show_dialog] ( &string_0CD093 )
    COP [set_flag] ( #$8004 )

  loc_0CD049:
    COP [branch_if_flag] ( #$8007, &code_0CD056 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0CD049
}

code_0CD056 {
    COP [walk_to_y] ( #04, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0CD056

  loc_0CD063:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [set_flag] ( #$81A5 )
    COP [show_dialog] ( &string_0CD10D )

  loc_0CD070:
    COP [walk_to_y] ( #04, #11, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD070

  loc_0CD07D:
    COP [walk_to_x] ( #07, #11, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CD07D

  loc_0CD08A:
    COP [solid_off]
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_0CD093 `[DFT][TPL:A]Like moths to a flame.[N]That's what you are.[FIN]Orders from the Ruler.[N][PAU:14]If you straighten up I'll[N]forgive your mistakes.[N][PAU:28]Do it! [PAU:14]Take those two![END]`

string_0CD10D `[DEF][TPL:A]Don't worry. [PAU:14]They're being[N]taken to his spaceship,[N][PAU:14]so they can escape.[FIN]It's strange??[PAU:1E] Listen.[N][PAU:1E]I've had it with[N]this disgusting job.[FIN]I thought I'd take over[N]the world, but I failed.[N][PAU:14]In the end I wanted to[N]get the ruler in trouble.[FIN]I'll tell you the[N][PAL:2]Blue Password[PAL:0].[N][PAU:14]You need it to go to the[N]back of the Fortress.[FIN][N] [NAM:0] learned the [PAL:2][N] Blue Password![PAL:0]![FIN][TPL:A]I'm going.[N][PAU:1E]...Going where?[FIN][PAU:1E]The wind has[N]no destination.[END]`