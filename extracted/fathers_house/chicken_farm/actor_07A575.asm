---------------------------------------------

actor_07A575 [
  actor < #00, #00, #49, #00, #00, {

  code_07A57A:
    COP [set_flag] ( #$83D5 )
    COP [solid_on]
    COP [set_interact] ( &code_07A5AF )

  code_07A584:
    COP [mark_resume]
    COP [wait_facing] ( &code_07A584 )
    COP [wander_rect] ( #14, #1C, #05, #08 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_07A584

  code_07A598:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_07A59C:
    COP [mark_resume]
    COP [follower_step] ( #08, #$FFFF )
    COP [wait_anim_frames]
    BRA loc_07A59C

  loc_07A5A7:
    LDA $@2AEAA5
    COP [solid_on]
    BRA code_07A584
} >
]

code_07A5AF {
    COP [switch_param] ( #02, #02, &code_07A5C4 )
    COP [branch_if_focus_id] ( #56, &code_07A5BF )
    COP [show_dialog] ( &string_07A5EA )
    RTL 
}

code_07A5BF {
    COP [show_dialog] ( &string_07A604 )
    RTL 
}

code_07A5C4 {
    COP [branch_if_focus_id] ( #56, &code_07A5D3 )
    COP [show_dialog] ( &string_07A5F7 )
    COP [set_resume] ( @code_07A598 )
    RTL 
}

code_07A5D3 {
    COP [branch_if_flags] ( #$11BA, #$01BB, &code_07A5E5 )
    COP [show_dialog] ( &string_07A615 )
    COP [set_resume] ( @code_07A598 )
    RTL 
}

code_07A5E5 {
    COP [show_dialog] ( &string_07A653 )
    RTL 
}

string_07A5EA `[DEF][DLY:1][N]Kluck![DLY:0][END]`

string_07A5F7 `[DEF][DLY:1][N]Kluck![DLY:0][END]`

string_07A604 `[DEF]Kluck! Feed me![END]`

string_07A615 `[DEF]We have a chicken[N]coop where we can[N]feather our nest with[N]just a little down![END]`

string_07A653 `[DEF]Katrina is hiding in the[N][PAL:2]shadow of the house[PAL:0].[END]`