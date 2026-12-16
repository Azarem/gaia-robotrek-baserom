---------------------------------------------

actor_0AE71B [
  actor < #10, #00, #49, #00, #00, {

  code_0AE720:
    COP [gate_flag] ( #$80F8 )
    COP [set_interact] ( &code_0AE771 )
    COP [solid_on]
    COP [solid_on_at] ( #FF, #01 )

  code_0AE72E:
    COP [wait_facing_anim] ( #10, &code_0AE72E )
    COP [set_anim] ( #13 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #0E, #16, #FF, &code_0AE741 )
    BRA code_0AE72E
} >
]

code_0AE741 {
    COP [branch_if_pad_clear] ( #$0200, &code_0AE72E )
    COP [set_anim] ( #10 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AE95A )
    BRA code_0AE72E

  code_0AE752:
    COP [solid_off_at] ( #FF, #01 )
    COP [set_flag] ( #$8001 )
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0AE75E:
    COP [mark_resume]
    COP [follower_step_anim] ( #18, #10, #08, #$0000 )
    COP [wait_anim_frames]
    BRA loc_0AE75E

  loc_0AE76B:
    ADC ($E7), Y
    COP [solid_on]
    BRA code_0AE72E
}

code_0AE771 {
    COP [branch_if_flag] ( #$80F7, &code_0AE782 )
    COP [show_dialog] ( &string_0AE7CE )
    COP [choice_menu] ( #$0202, &code_list_0AE78C )
    RTL 
}

code_0AE782 {
    COP [show_dialog] ( &string_0AE86F )
    COP [set_resume] ( @code_0AE752 )
    RTL 
}

code_list_0AE78C [
  &code_0AE7A1   ;00
  &code_0AE792   ;01
  &code_0AE7A1   ;02
]

code_0AE792 {
    COP [set_flag] ( #$80F7 )
    COP [show_dialog] ( &string_0AE891 )
    COP [choice_menu] ( #$0202, &code_list_0AE7AC )
    RTL 
}

code_0AE7A1 {
    COP [show_dialog] ( &string_0AE8D0 )
    COP [choice_menu] ( #$0202, &code_list_0AE78C )
    RTL 
}

code_list_0AE7AC [
  &code_0AE7C0   ;00
  &code_0AE7B2   ;01
  &code_0AE7C0   ;02
]

code_0AE7B2 {
    COP [show_dialog] ( &string_0AE8F0 )
    COP [set_flag] ( #$80F6 )
    COP [set_resume] ( @code_0AE752 )
    RTL 
}

code_0AE7C0 {
    COP [show_dialog] ( &string_0AE929 )
    COP [set_flag] ( #$80F5 )
    COP [set_resume] ( @code_0AE752 )
    RTL 
}

string_0AE7CE `[DEF]How did you get[N]here!?[N]Well, that doesn't matter![N]I am [PAL:2]Dr.G[PAL:0].[FIN]As a test we came[N]into the computer.[N]But my stupid Assistant[N]can't find the exit![FIN]Can you lead me to[N]my laboratory?[N][STR:@string_0AE981]`

string_0AE86F `[DEF][TPL:16]Where are you[N]going! Please[N]lead me.[END]`

string_0AE891 `[CLR]What do you want? I'll[N]decide when I get out![N] Information.[N] I want money.`

string_0AE8D0 `[CLR]Don't say that![N]Is there some way...[N][STR:@string_0AE981]`

string_0AE8F0 `[CLR]About [PAL:2]Dr.Akihabara[PAL:0]?[N]OK! I will tell you![N]I'm counting on you![END]`

string_0AE929 `[CLR]What!? [PAU:1E]Money!?[N][PAU:1E]I... I will pay you![N]Now, let's go![END]`

string_0AE95A `[DEF]Hey you! On the road![N]Are you ignoring me!?[END]`

string_0AE981 ` I will think about it.[N] No way.`