---------------------------------------------

actor_06B800 [
  actor < #00, #00, #69, #00, #00, {

  code_06B805:
    COP [gate_flag] ( #$807B )
    COP [branch_if_flag] ( #$8348, &code_06B82E )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8003, &code_06B818 )
    RTL 
} >
]

code_06B818 {
    LDA #$2000
    TRB $06

  loc_06B81D:
    COP [walk_to_y] ( #04, #01, #1B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06B81D

  loc_06B82A:
    COP [set_flag] ( #$8004 )
}

code_06B82E {
    LDA #$2000
    TRB $06
    COP [teleport_xy_facing] ( #18, #1B, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_06B849 )

  code_06B83E:
    COP [wait_facing] ( &code_06B83E )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_06B83E
}

code_06B849 {
    COP [branch_if_focus_id] ( #56, &code_06B853 )
    COP [show_dialog] ( &string_06B858 )
    RTL 
}

code_06B853 {
    COP [show_dialog] ( &string_06B86A )
    RTL 
}

string_06B858 `[DEF][N]Squeak! Squeak![END]`

string_06B86A `[DEF]Just in time! Squeak![N]You saved my little one.[N]Thank you! Squeak![FIN]You can get below the[N]Tower from over there.[FIN]Squeak! There are[N]ghosts shaped like dolls,[N]be careful! Squeak![END]`