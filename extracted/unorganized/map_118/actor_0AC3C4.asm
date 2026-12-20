---------------------------------------------

actor_0AC3C4 [
  actor < #00, #00, #49, #00, #00, {

  code_0AC3C9:
    COP [gate_flag] ( #$80E5 )
    COP [set_interact] ( &code_0AC40D )
    COP [solid_on]

  code_0AC3D3:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_0AC3E6 )
    COP [wait_facing] ( &code_0AC3D3 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0AC3D3
} >
]

code_0AC3E6 {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0AC3D3

  loc_0AC3ED:
    COP [walk_to_y] ( #05, #12, #36 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC3ED

  loc_0AC3FA:
    COP [walk_to_x] ( #06, #12, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC3FA

  loc_0AC407:
    COP [set_flag] ( #$8003 )
    BRA code_0AC3D3
}

code_0AC40D {
    COP [branch_if_companions] ( #$0002, &code_0AC42B )
    COP [show_dialog] ( &string_0AC430 )
    COP [set_interact] ( &code_0AC41C )
    RTL 
}

code_0AC41C {
    COP [branch_if_companions] ( #$0002, &code_0AC42B )
    COP [show_dialog] ( &string_0AC47E )
    COP [set_flag] ( #$8002 )
    RTL 
}

code_0AC42B {
    COP [show_dialog] ( &string_0AC4E9 )
    RTL 
}

string_0AC430 `[DEF][DLY:9]...[DLY:1]What?[PAU:1E] “Father”!?[N][DLY:0]I'm footloose and[N]fancy-free! I don't know[N]guys like you![END]`

string_0AC47E `[DEF]Go away, kid, ya bother[N]me. I'm one of the[N]Hacker scientists, [N][PAL:2]Dr.Akihabara[PAL:0]![FIN]If I say I don't know[N]you, I don't know you![END]`

string_0AC4E9 `[DEF]... A mouse?[END]`