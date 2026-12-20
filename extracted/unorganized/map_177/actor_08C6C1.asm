---------------------------------------------

actor_08C6C1 [
  actor < #00, #00, #49, #00, #00, {

  code_08C6C6:
    COP [gate_flag] ( #$813E )
    COP [branch_if_flag] ( #$813D, &code_08C7D1 )
    COP [branch_if_flag] ( #$813C, &code_08C772 )
    COP [solid_on]
    COP [set_interact] ( &code_08C822 )

  code_08C6DC:
    COP [branch_if_flag] ( #$8002, &code_08C6ED )
    COP [wait_facing] ( &code_08C6DC )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08C6DC
} >
]

code_08C6ED {
    COP [branch_if_flag] ( #$8006, &code_08C713 )
    COP [branch_if_flag] ( #$8003, &code_08C706 )
    COP [branch_if_flag] ( #$8004, &code_08C727 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08C6ED
}

code_08C706 {
    COP [set_anim_spd_vy] ( #04, #01, #02 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$0003 )
    BRA code_08C6ED
}

code_08C713 {
    COP [walk_to_x] ( #07, #01, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_08C713

  loc_08C720:
    COP [unmask_input] ( #$FF50 )
    JMP $&code_08C772
}

code_08C727 {
    COP [branch_if_flag] ( #$8006, &code_08C747 )
    COP [branch_if_flag] ( #$8005, &code_08C73A )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_08C727
}

code_08C73A {
    COP [set_anim_spd_vy] ( #05, #01, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$0005 )
    BRA code_08C727
}

code_08C747 {
    COP [walk_to_x] ( #07, #01, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_08C747

  loc_08C754:
    COP [walk_to_y] ( #04, #01, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08C754

  loc_08C761:
    COP [walk_to_x] ( #07, #01, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08C761

  loc_08C76E:
    COP [unmask_input] ( #$FF50 )
}

code_08C772 {
    LDA #$0100
    TSB $06
    COP [teleport_xy_facing] ( #18, #04, #01 )
    COP [set_flag] ( #$813C )
    COP [set_interact] ( &code_08C849 )
    COP [solid_on]

  code_08C786:
    COP [wait_facing] ( &code_08C786 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$2007, #$8008, &code_08C786 )
    COP [branch_if_at_xy_facing] ( #16, #03, #FF, &code_08C7A0 )
    BRA code_08C786
}

code_08C7A0 {
    COP [mask_input] ( #$FF50 )
    COP [start_screen_effect] ( #01, #01, #10 )
    COP [delay_frames] ( #$0078 )
    COP [set_flag] ( #$813D )
    LDA #$0003
    STA $0608
    LDA #$0180
    STA $060A
    LDA #$0070
    STA $060C
    COP [queue_sfx_2] ( #1B )
    COP [request_map] ( #$017B, #06, #01, #0A, #2B )
    COP [mark_resume]
    RTL 
}

code_08C7D1 {
    COP [set_flag] ( #$0321 )
    COP [teleport_xy_facing] ( #17, #0B, #00 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_08CA81 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08CAC9 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08CB3B )
    COP [solid_off]
    STZ $30

  loc_08C800:
    COP [walk_seeks] ( #00, #02, #04, #01 )
    COP [wait_anim_done]
    BRA loc_08C800

  loc_08C80A:
    COP [walk_to_y] ( #04, #01, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08C80A

  loc_08C817:
    COP [set_flag] ( #$813E )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_08C822 {
    COP [branch_if_companions] ( #$0002, &code_08C867 )
    COP [branch_if_flag] ( #$813B, &code_08C837 )
    COP [show_dialog] ( &string_08C86C )
    COP [set_flag] ( #$813B )
    RTL 
}

code_08C837 {
    COP [show_dialog] ( &string_08C975 )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$8001 )
    COP [mask_input] ( #$FF50 )
    RTL 
}

code_08C849 {
    COP [branch_if_companions] ( #$0002, &code_08C867 )
    COP [show_dialog] ( &string_08C9FD )
    COP [set_flag] ( #$8007 )
    COP [set_interact] ( &code_08C85C )
    RTL 
}

code_08C85C {
    COP [branch_if_companions] ( #$0002, &code_08C867 )
    COP [show_dialog] ( &string_08CA43 )
    RTL 
}

code_08C867 {
    COP [show_dialog] ( &string_08CB74 )
    RTL 
}

string_08C86C `[DEF][TPL:3]How do you like the ship?[N]It's the “Metal Iron”,[N]and it's all mine![FIN]It's a long story. My[N]business failed, and I[N]put it up as collateral[N]on a loan.[FIN]Then I was told if I spied[N]on a certain kid from a[N]certain planet, they[N]would give it back.[FIN]So [PAU:28]I watched you.[N][PAU:1E]What? Common thief?[N][PAU:1E]Well, That's just a [N]side business.[END]`

string_08C975 `[DEF][TPL:3]Why were you in a place[N]like that?[FIN][PAU:3C]...[PAU:3C]What!?[N]Going to the Fortress!?[FIN]You might save her, but[N][PAU:1E]if you make enemies of[N]them, 1000 lives won't[N]be enough![END]`

string_08C9FD `[DEF][TPL:3]Who is she! I have[N][PAU:1E]business at the Fortress.[N]I'm a real businessman![FIN][JMP:&string_08CA43+M]`

string_08CA43 `[DEF][TPL:3][::]With Warp we'll get to[N]the Fortress in one jump.[N]Sit down there.[END]`

string_08CA81 `[DEF][TPL:3]We've arrived at the[N]right location. Follow me![FIN][TPL:4]Wait![N]I'll go with you!![NXT]`

string_08CAC9 `[DEF][TPL:3]You're kidding!![FIN][PAU:1E]If you come along it will[N]just complicate things.[N]Stay here![FIN][TPL:4]Excuse me![N]What do you mean by that?![N][PAU:1E]Call me Mint![NXT]`

string_08CB3B `[DEF][TPL:3]Anyway, [PAU:1E]if I go in[N]I'll talk to them.[N][PAU:1E]Hold down the fort![END]`

string_08CB74 `[DEF][TPL:3]The news is out![N][NAM:0] right?[END]`