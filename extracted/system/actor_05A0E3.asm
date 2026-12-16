---------------------------------------------

actor_05A0E3 [
  actor < #00, #00, #49, #00, #00, {

  code_05A0E8:
    COP [branch_if_map] ( #$0139, &code_05A101 )
    COP [branch_if_map] ( #$000A, &code_05A101 )
    COP [snap_to_player_if_flag] ( #$00C8, &code_05A11D )

  code_05A0FA:
    COP [set_flag] ( #$00C8 )
    COP [destroy_self]
    RTL 
} >
]

code_05A101 {
    COP [set_flag] ( #$00C8 )
    COP [solid_on]
    COP [set_interact] ( &code_05A13B )

  code_05A10B:
    COP [wait_facing] ( &code_05A10B )
    COP [wander_rect] ( #1E, #2B, #02, #11 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05A10B
}

code_05A11D {
    COP [branch_if_at_xy_facing] ( #17, #03, #00, &code_05A0FA )
    COP [solid_off]
    COP [claim_follower_slot]

  loc_05A128:
    COP [mark_resume]
    COP [follower_step] ( #09, #$FFFF )
    COP [wait_anim_frames]
    BRA loc_05A128

  loc_05A133:
    TSC 
    LDA ($EA, X)
    NOP 
    COP [solid_on]
    BRA code_05A10B
}

code_05A13B {
    COP [branch_if_focus_id] ( #56, &code_05A152 )
    COP [show_dialog] ( &string_05A16E )
    COP [branch_if_flags] ( #$135C, #$818C, &code_05A164 )
    COP [set_resume] ( @code_05A10B )
    RTL 
}

code_05A152 {
    COP [show_dialog] ( &string_05A177 )
    COP [branch_if_flags] ( #$135C, #$818C, &code_05A164 )
    COP [set_resume] ( @code_05A10B )
    RTL 
}

code_05A164 {
    COP [set_flag] ( #$80C8 )
    COP [set_resume] ( @code_05A11D )
    RTL 
}

string_05A16E `[DEF][N]Woof![N][END]`

string_05A177 `[DEF]I want to play! Woof![N]Someone, take me out![END]`