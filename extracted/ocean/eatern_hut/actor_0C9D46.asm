---------------------------------------------

actor_0C9D46 [
  actor < #01, #00, #49, #00, #00, {

  code_0C9D4B:
    COP [gate_flag] ( #$81B4 )
    COP [solid_on]
    COP [set_interact] ( &code_0C9DB2 )
    COP [branch_if_flag] ( #$81B3, &code_0C9D6B )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0C9DFD )
    COP [unmask_input] ( #$FF50 )
} >
]

code_0C9D6B {
    COP [wait_facing] ( &code_0C9D6B )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0C9D6B

  code_0C9D76:
    COP [solid_off]
    STZ $30

  loc_0C9D7A:
    COP [walk_seeks] ( #00, #02, #08, #01 )
    COP [wait_anim_done]
    BRA loc_0C9D7A

  loc_0C9D84:
    COP [walk_to_y] ( #08, #01, #2C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0C9D84

  loc_0C9D91:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CA054 )

  loc_0C9D9A:
    COP [walk_to_y] ( #08, #01, #2F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0C9D9A

  loc_0C9DA7:
    COP [set_flag] ( #$81B4 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_0C9DB2 {
    COP [branch_if_companions] ( #$0002, &code_0C9DF8 )
    COP [branch_if_flag] ( #$81B3, &code_0C9DC7 )
    COP [show_dialog] ( &string_0C9E28 )
    COP [set_flag] ( #$81B3 )
    RTL 
}

code_0C9DC7 {
    COP [branch_if_flag] ( #$81B5, &code_0C9DD2 )

  code_0C9DCD:
    COP [show_dialog] ( &string_0C9ED4 )
    RTL 
}

code_0C9DD2 {
    COP [branch_if_flag] ( #$8188, &code_0C9DCD )
    COP [branch_if_focus_id] ( #6E, &code_0C9DE2 )
    COP [show_dialog] ( &string_0C9F02 )
    RTL 
}

code_0C9DE2 {
    COP [release_id] ( #6E )
    COP [show_dialog] ( &string_0C9F6F )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_0C9D76 )
    RTL 
}

code_0C9DF8 {
    COP [show_dialog] ( &string_0C9E0C )
    RTL 
}

string_0C9DFD `[DF2].....[PAU:1E]Hah...[END]`

string_0C9E0C `[DEF]...Oh, a mouse![N]Get out of here![END]`

string_0C9E28 `[DEF]...[PAU:14]Oh! Oh! [PAU:14]It's you![FIN][DLY:1]Get out! Get out![N][DLY:0]An awful thing happened[N]to me because of you![FIN]The ship was wrecked. It[N]was a remote island - no[N]materials to repair it![N]Like salt in my wounds![END]`

string_0C9ED4 `[DEF]Everything that's[N]happened to me has been[N]your fault!![N]What can I do?![END]`

string_0C9F02 `[DEF]What? You're looking for[N]the Fever Flower?[N]Then bring me the[N][PAL:2]ship parts[PAL:0]![FIN]I'm missing [PAL:2]Scrap 7[PAL:0]![N]If you can arrange that[N]I'll listen to you![END]`

string_0C9F6F `[DEF]That... [PAU:14]that's[N][PAL:2]Scrap 7[PAL:0]![N][PAU:1E]Give it to me![PAU:A] [PAU:A]Bring[N]it over here![FIN]What?![N][PAU:A]The Fever Flower?[FIN]It might not work, but[N][PAL:2]it grows under the tree[N]behind this house![PAL:0][PAU:14] [N]Help yourself![FIN] [NAM:0] has lost[N][PAL:2] Scrap 7[PAL:0]![FIN]All right...[N]Now I can get off[N]of this remote island![END]`

string_0CA054 `[DFT]OK?![N][PAU:14]I'm not trying to[N]run away![N]If the user wants,[FIN]I'll be back with an[N]exciting new plan![N]Until then,[PAU:14] See ya![N][PAU:14]Wah hah hah![END]`