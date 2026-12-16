---------------------------------------------

actor_0ADBEF [
  actor < #00, #00, #49, #00, #00, {

  code_0ADBF4:
    COP [gate_flag] ( #$80F2 )
    COP [set_interact] ( &code_0ADC5F )
    COP [solid_on]
    COP [branch_if_flag] ( #$80F1, &code_0ADC18 )

  code_0ADC04:
    COP [mark_resume]
    COP [wait_facing] ( &code_0ADC04 )
    COP [wander_rect] ( #00, #0A, #20, #29 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0ADC04
} >
]

code_0ADC18 {
    COP [wait_facing] ( &code_0ADC18 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0ADC18

  code_0ADC23:
    COP [solid_off]
    STZ $30

  loc_0ADC27:
    COP [walk_seeks] ( #00, #03, #04, #11 )
    COP [wait_anim_done]
    BRA loc_0ADC27

  loc_0ADC31:
    COP [walk_to_y] ( #04, #11, #2D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ADC31

  loc_0ADC3E:
    COP [walk_to_x] ( #06, #12, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ADC3E

  loc_0ADC4B:
    COP [unmask_input] ( #$FFF0 )

  loc_0ADC4F:
    COP [walk_to_y] ( #04, #11, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ADC4F

  loc_0ADC5C:
    COP [destroy_self]
    RTL 
}

code_0ADC5F {
    COP [branch_if_flag] ( #$80F1, &code_0ADC6A )
    COP [show_dialog] ( &string_0ADC87 )
    RTL 
}

code_0ADC6A {
    COP [branch_if_companions] ( #$0002, &code_0ADC82 )
    COP [show_dialog] ( &string_0ADCD2 )
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$80F2 )
    COP [set_resume] ( @code_0ADC23 )
    RTL 
}

code_0ADC82 {
    COP [show_dialog] ( &string_0ADCBE )
    RTL 
}

string_0ADC87 `[DEF][TPL:2]Understand what I feel?[N][PAU:1E]I serve the Hackers[N]any way I can...[END]`

string_0ADCBE `[DEF][TPL:2][N]...............[END]`

string_0ADCD2 `[DEF][TPL:2][DLY:9]...Wha...[DLY:0] What[N]have I done?![FIN]...............[N][NAM:0]?...[N][PAU:3C]It's all coming back to[N][PAU:1E]me. I did something bad...[FIN][NAM:0], listen to me.[N][PAU:1E]Even though I lost my[N]memory, I'm afraid I've[N]made a terrible thing.[FIN]I made a very powerful[N]new [PAL:2]Laser[PAL:0].[N]They're thinking of[N]targeting Rococo.[FIN]If that's true, Rococo[N]is in danger![N][PAU:1E]Quick, [N]follow me![END]`