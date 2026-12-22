---------------------------------------------

actor_0AA86A [
  actor < #00, #00, #49, #00, #00, {

  code_0AA86F:
    COP [solid_on]
    COP [branch_if_flags] ( #$1104, #$0105, &code_0AA891 )

  loc_0AA879:
    COP [set_interact] ( &code_0AA920 )
} >
]

code_0AA87D {
    COP [mark_resume]
    COP [wait_facing] ( &code_0AA87D )
    COP [wander_rect] ( #11, #1C, #1A, #1A )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0AA87D
}

code_0AA891 {
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [set_interact] ( &code_0AA937 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0AA9F9 )
    COP [unmask_input] ( #$FF50 )
}

code_0AA8AE {
    COP [branch_if_flags] ( #$2001, #$0002, &code_0AA8C1 )
    COP [wait_facing] ( &code_0AA8AE )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_0AA8AE
}

code_0AA8C1 {
    COP [mask_input] ( #$FF50 )
    LDA #$0100
    TRB $06
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AAA50 )
    COP [set_flag] ( #$8003 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$8002 )
    LDA #$0100
    TSB $06
    BRA loc_0AA879
}

code_0AA8E7 {
    COP [walk_to_x] ( #0B, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0AA8E7

  loc_0AA8F4:
    COP [walk_to_y] ( #08, #01, #20 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AA8F4

  loc_0AA901:
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_0AA908 {
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0AA90C:
    COP [mark_resume]
    COP [follower_step_anim] ( #08, #00, #08, #$0000 )
    COP [wait_anim_frames]
    BRA loc_0AA90C

  loc_0AA919:
    JSR $02A9
    MVP #$4C, #$7D
    TAY 
}

code_0AA920 {
    COP [branch_if_companions] ( #$0002, &code_0AA96E )
    COP [branch_if_flag] ( #$8188, &code_0AA969 )
    COP [branch_if_flag] ( #$8105, &code_0AA946 )
    COP [show_dialog] ( &string_0AA97D )
    RTL 
}

code_0AA937 {
    COP [branch_if_companions] ( #$0002, &code_0AA978 )
    COP [show_dialog] ( &string_0AAA8C )
    COP [set_flag] ( #$8001 )
    RTL 
}

code_0AA946 {
    COP [branch_if_focus_id] ( #5B, &code_0AA950 )
    COP [show_dialog] ( &string_0AAAD8 )
    RTL 
}

code_0AA950 {
    COP [show_dialog] ( &string_0AAB0F )
    COP [mask_input] ( #$FFF0 )
    COP [release_id] ( #5B )
    COP [set_flag] ( #$8188 )
    COP [apply_flag_reset] ( #$0379 )
    COP [set_resume] ( @code_0AA8E7 )
    RTL 
}

code_0AA969 {
    COP [show_dialog] ( &string_0AAB7F )
    RTL 
}

code_0AA96E {
    COP [show_dialog] ( &string_0AABEB )
    COP [set_resume] ( @code_0AA908 )
    RTL 
}

code_0AA978 {
    COP [show_dialog] ( &string_0AABEB )
    RTL 
}

string_0AA97D `[DEF]You came here looking[N]for my treasure, too?[N]Ha ha ha.[FIN]What do you think? These[N]are my family heirlooms.[N]I don't like to bring them[N]out, but everyone asks.[END]`

string_0AA9F9 `[DEF][TPL:18]Don't be silly![N]Who could be here[N]besides you!?[FIN][PAL:3]Woman:[N][PAL:0]I don't know![N]Really![N]Please believe me!![END]`

string_0AAA50 `[DEF][TPL:18]Anyway![PAU:1E] Get out![N]Never show your face in[N]this neighborhood again![END]`

string_0AAA8C `[DEF][TPL:18]She stole my jewelry![FIN]I went out, and when I[N]came back the Jewelry was[N]gone and she was there![END]`

string_0AAAD8 `[DEF][TPL:18]Who could it have been[N]if it wasn't her?[N]No one else was here![END]`

string_0AAB0F `[DEF][TPL:18]...[PAU:1E]Yeah![N]Those are my Jewels![N]Where were they?![FIN]What? [PAU:14]The mouse did it?![N][PAU:14]I wonder...[N]I wronged Coker.[N]I must apologize to her![END]`

string_0AAB7F `[DEF][TPL:18]Thanks for what you did.[N]I almost did something[N]really foolish.[FIN]I doubted you because[N]I didn't know the truth...[N]I'm really ashamed[N]Please forgive me.[END]`

string_0AABEB `[DEF][TPL:18][DLY:1]Hmmm![N][PAU:1E][DLY:0]You've come looking[N]for my jewelry again!?[END]`