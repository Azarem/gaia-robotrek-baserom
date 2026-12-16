---------------------------------------------

actor_098B13 [
  actor < #00, #00, #49, #00, #00, {

  code_098B18:
    COP [gate_flag_expr] ( #$1087, #$808F )
    COP [solid_on]
    COP [set_interact] ( &code_098B6F )

  code_098B24:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8005, &code_098B3E )
    COP [wait_facing] ( &code_098B24 )
    COP [wander_rect] ( #06, #0C, #18, #1A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_098B24
} >
]

code_098B3E {
    COP [solid_off]
    COP [solid_off]
    STZ $30

  loc_098B44:
    COP [walk_seeks] ( #02, #00, #08, #01 )
    COP [wait_anim_done]
    BRA loc_098B44

  loc_098B4E:
    COP [walk_to_x] ( #0B, #01, #08 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_098B4E

  loc_098B5B:
    COP [walk_to_y] ( #08, #01, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_098B5B

  loc_098B68:
    COP [set_flag] ( #$8001 )
    COP [destroy_self]
    RTL 
}

code_098B6F {
    COP [show_dialog] ( &string_098B82 )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_098B3E )
    RTL 
}

string_098B82 `[DEF]What? [PAU:1E][NAM:0]?![N]It's me![N]Don't you recognize me?[N]Wait over there.[END]`