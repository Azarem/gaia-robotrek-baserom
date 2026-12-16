?BANK 0A

?INCLUDE 'actor_0AEA71'

---------------------------------------------

actor_0A88AA [
  actor < #00, #00, #49, #00, #00, {

  code_0A88AF:
    COP [branch_if_flags] ( #$118B, #$018C, &code_0A8956 )
    COP [branch_if_flags] ( #$135C, #$018C, &code_0A88F9 )
    COP [npc_spawn_gate]
    COP [solid_on]
    COP [set_interact] ( &code_0A896C )

  loc_0A88C7:
    COP [set_move_profile] ( #0D )

  code_0A88CA:
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_0A88CA )
    COP [wander_rect] ( #18, #1E, #17, #1B )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0A88CA

  code_0A88DE:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0A88E2:
    COP [mark_resume]
    COP [follower_step] ( #09, #$0002 )
    COP [wait_anim_frames]
    BRA loc_0A88E2

  loc_0A88ED:
    JMP ($&actor_0AEA71.code_0AEA89)
} >
]

code_0A88F0 {
    NOP 
    COP [solid_on]
    COP [set_flag] ( #$0001 )
    BRA loc_0A88C7
}

code_0A88F9 {
    COP [teleport_xy_facing] ( #14, #17, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0A8990 )

  code_0A8904:
    COP [branch_if_flag] ( #$8004, &code_0A8915 )
    COP [wait_facing] ( &code_0A8904 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0A8904
}

code_0A8915 {
    COP [walk_to_y] ( #09, #03, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0A8915

  loc_0A8922:
    COP [walk_to_x] ( #0C, #03, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A8922

  loc_0A892F:
    COP [walk_to_y] ( #09, #03, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A892F

  loc_0A893C:
    COP [walk_to_x] ( #0C, #03, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A893C

  loc_0A8949:
    COP [walk_to_y] ( #09, #03, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A8949
}

code_0A8956 {
    COP [teleport_xy_facing] ( #16, #0F, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_0A8990 )

  code_0A8961:
    COP [wait_facing] ( &code_0A8961 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_0A8961
}

code_0A896C {
    COP [branch_if_companions] ( #$0002, &code_0A8990 )
    COP [branch_if_focus_id] ( #56, &code_0A898B )
    COP [show_dialog] ( &string_0A8995 )
    COP [branch_if_flag] ( #$8002, &code_0A898A )
    COP [set_flag] ( #$8001 )
    COP [set_resume] ( @code_0A88DE )
}

code_0A898A {
    RTL 
}

code_0A898B {
    COP [show_dialog] ( &string_0A89A0 )
    RTL 
}

code_0A8990 {
    COP [show_dialog] ( &string_0A89E1 )
    RTL 
}

string_0A8995 `[DEF][N]Bow wow![END]`

string_0A89A0 `[DEF]My master is usually a[N]strong-willed tomboy, but[N]sometimes she's gentle.[END]`

string_0A89E1 `[DEF][N]Bow wow![END]`