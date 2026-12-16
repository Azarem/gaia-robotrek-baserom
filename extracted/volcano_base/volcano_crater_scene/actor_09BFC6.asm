---------------------------------------------

actor_09BFC6 [
  actor < #01, #00, #48, #00, #00, {

  code_09BFCB:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_09BFD4 )
    RTL 
} >
]

code_09BFD4 {
    COP [walk_to_y] ( #04, #11, #0D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_09BFD4

  loc_09BFE1:
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09C00E )

  loc_09BFEA:
    COP [walk_to_y] ( #08, #01, #14 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09BFEA

  loc_09BFF7:
    COP [set_flag] ( #$8002 )
    COP [set_flag] ( #$8090 )
    COP [set_flag] ( #$80BF )
    COP [request_map] ( #$007B, #06, #00, #03, #13 )
    COP [mark_resume]
    RTL 
}

string_09C00E `[DFT][PAL:2]Villager:[N][PAL:0]...[PAU:1E]Ya-ya-ya-ya!![FIN]What is this![N]Something huge has come![N]Terrible, terrible![END]`