---------------------------------------------

actor_08A62C [
  actor < #00, #00, #49, #00, #00, {

  code_08A631:
    COP [gate_flag] ( #$8139 )

  loc_08A635:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8001, &code_08A642 )
    BRA loc_08A635
} >
]

code_08A642 {
    COP [walk_to_y] ( #08, #01, #14 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_08A642

  loc_08A64F:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [play_music_fade] ( #0D )
    COP [show_dialog] ( &string_08A677 )
    COP [set_flag] ( #$8002 )
    COP [show_dialog] ( &string_08A6B6 )

  loc_08A663:
    COP [walk_to_y] ( #08, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A663

  loc_08A670:
    COP [set_flag] ( #$8003 )
    COP [destroy_self]
    RTL 
}

string_08A677 `[DF2][PAL:2]Soldier:[N][PAL:0]This is awful![N]A telegram from Gateau.[N]It... [PAU:1E]I......[NXT]`

string_08A6B6 `[DF2][TPL:15]Tell me![N]And no excuses![FIN][PAL:2]Soldier:[N][PAL:0]I.. I'll read it.[FIN][PAL:2]Tira and the Tetron[N]are mine. You can't[N]win. Stop resisting! [N]Surrender now![FIN]Otherwise Tira[N]will lose her life.[N][N][PAU:3C][DLY:7]Hacker Ruler [PAU:14]Gateau[FIN][PAL:0][TPL:15]......[DLY:0]What! Is he the[N]Hacker's Ruler?[N][PAU:1E]I didn't think...[FIN]We have to do something![N][PAU:1E]Gather everyone in the[N]Meeting Room! We'll[N]decide what to do![END]`