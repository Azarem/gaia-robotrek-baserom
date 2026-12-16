---------------------------------------------

actor_0CA936 [
  actor < #00, #00, #49, #00, #02, {

  loc_0CA93B:
    COP [mark_resume]
    COP [branch_if_flags] ( #$1001, #$0002, &code_0CA94C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0CA93B
} >
]

code_0CA94C {
    COP [set_anim_spd] ( #10, #20 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #11, #20 )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CA967 )
    COP [set_flag] ( #$8002 )
    BRA loc_0CA93B
}

string_0CA967 `[DEF]No,[N]not really[N][PAU:1E][PAL:2]"Buckyˮ [PAL:0]means a[N][PAL:2]Crank Caller[PAL:0].[FIN]Long ago a[N]bucktoothed guy[N][PAL:2]Mr.Bucky[PAL:0],would[N]crank call people.[FIN][PAU:1E]So, [DLY:9][PAL:2]Debugme[DLY:0][PAL:0] is the name.[NXT]`