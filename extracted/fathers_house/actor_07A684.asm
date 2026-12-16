?INCLUDE 'actor_07A575'

---------------------------------------------

actor_07A684 [
  actor < #00, #00, #49, #00, #00, {

  code_07A689:
    COP [gate_flag] ( #$01BA )
    COP [branch_if_map] ( #$0071, &code_07A69D )
    COP [branch_if_flag] ( #$81BB, &code_07A6CD )
    COP [gate_flag] ( #$01BC )
} >
]

code_07A69D {
    COP [snap_to_player_if_flag] ( #$01BC, &code_07A6B8 )
    COP [gate_flag] ( #$81BB )
    COP [solid_on]
    COP [set_interact] ( &code_07A6E8 )

  code_07A6AD:
    COP [wait_facing] ( &code_07A6AD )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_07A6AD
}

code_07A6B8 {
    COP [solid_off]
    COP [claim_follower_slot]

  loc_07A6BC:
    COP [mark_resume]
    COP [follower_step] ( #08, #$01BB )
    COP [wait_anim_frames]
    BRA loc_07A6BC

  loc_07A6C7:
    INX 
    LDX $EA
    NOP 
    COP [solid_on]
}

code_07A6CD {
    COP [solid_on]
    COP [set_interact] ( &code_07A6E8 )
    COP [set_move_profile] ( #01 )

  code_07A6D6:
    COP [wait_facing] ( &code_07A6D6 )
    COP [wander_rect] ( #00, #1E, #00, #1E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_07A6D6
}

code_07A6E8 {
    COP [branch_if_focus_id] ( #56, &code_07A6F2 )
    COP [show_dialog] ( &actor_07A575.string_07A5EA )
    RTL 
}

code_07A6F2 {
    COP [branch_if_flag] ( #$81BB, &code_07A706 )
    COP [show_dialog] ( &string_07A70B )
    COP [set_flag] ( #$81BC )
    COP [set_resume] ( @code_07A6B8 )
    RTL 
}

code_07A706 {
    COP [show_dialog] ( &string_07A753 )
    RTL 
}

string_07A70B `[DEF]What? He's fussing about[N]me again? He's always[N]like that. I just went[N]for a walk. Cluck![END]`

string_07A753 `[DEF]It's nice that he worries[N]about me, but he's so[N]overprotective! Cluck![END]`