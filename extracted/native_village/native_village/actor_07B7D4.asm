?BANK 07

?INCLUDE 'actor_07DD6B'
?INCLUDE 'village_relief_07B2DF'

---------------------------------------------

actor_07B7D4 [
  actor < #00, #00, #49, #20, #00, {

  code_07B7D9:
    COP [branch_if_flags] ( #$10B0, #$0095, &code_07B836 )
    COP [set_interact] ( &code_07B849 )

  code_07B7E5:
    COP [branch_if_flags] ( #$1116, #$0117, &village_relief_07B2DF )
    COP [solid_on]
    COP [wait_facing] ( &code_07B7E5 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_07B7E5

  code_07B7FA:
    COP [play_music] ( #01 )
    COP [delay_frames] ( #$0064 )
    COP [play_music] ( #0F )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_07B980 )
    COP [set_flag] ( #$0001 )
    COP [unmask_input] ( #$FF50 )
    LDA #$0100
    TSB $06
    COP [set_interact] ( &code_07B878 )
    BRA code_07B7E5

  code_07B81F:
    COP [solid_off]
    COP [claim_follower_slot]

  loc_07B823:
    COP [mark_resume]
    COP [follower_step_anim] ( #15, #00, #08, #$FFFF )
    COP [wait_anim_frames]
    BRA loc_07B823

  loc_07B830:
    EOR #$02B8
    MVP #$80, #$AF
} >
]

code_07B836 {
    COP [set_sprite_palette] ( #08 )
    COP [set_interact] ( &code_07B896 )

  code_07B83D:
    COP [wait_facing_anim] ( #0D, &code_07B83D )
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    BRA code_07B83D
}

code_07B849 {
    COP [branch_if_companions] ( #$0002, &code_07B87D )
    COP [branch_if_flags] ( #$11C0, #$0116, &code_07B891 )
    COP [branch_if_flag] ( #$8095, &code_07B88C )
    COP [branch_if_flags] ( #$1084, #$0095, &code_07B887 )
    COP [show_dialog] ( &string_07B8FF )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_07B7FA )
    RTL 
}

code_07B878 {
    COP [show_dialog] ( &string_07B9CE )
    RTL 
}

code_07B87D {
    COP [show_dialog] ( &string_07B8D9 )
    COP [set_resume] ( @code_07B81F )
    RTL 
}

code_07B887 {
    COP [show_dialog] ( &string_07BA1E )
    RTL 
}

code_07B88C {
    COP [show_dialog] ( &string_07BA45 )
    RTL 
}

code_07B891 {
    COP [show_dialog] ( &string_07BA92 )
    RTL 
}

code_07B896 {
    COP [branch_if_focus_id] ( #56, &code_07B8A0 )
    COP [show_dialog] ( &actor_07DD6B.string_07DE19 )
    RTL 
}

code_07B8A0 {
    COP [show_dialog] ( &string_07B8A5 )
    RTL 
}

string_07B8A5 `[DEF]Now that I'm a mouse I[N]can't cook. I'm out of a[N]job! What am I gonna do?[END]`

string_07B8D9 `[DEF]A mouse![N]Mice are tasty![N]You could be lunch![END]`

string_07B8FF `[DEF]I'm the village cook, I[N]make delicious food![N]I simmer food for the[N]village in this Jar![FIN]Today's entree is...[N][PAL:2][PAU:1E]r[PAU:A]o[PAU:A]a[PAU:A]st[PAU:A] y[PAU:A]o[PAU:A]u![PAU:A][PAL:0][END]`

string_07B980 `[DEF]Did I scare you?[N][PAU:1E]That's an old joke handed[N]down through the years![N]It scares everyone.[END]`

string_07B9CE `[DEF]Ghosts have been showing[N]up at the Volcano. Broiled[N]or baked, you can't eat[N]them. I'm not happy![END]`

string_07BA1E `[DEF]I...I'm the cook!![N]I'm not evil![N]You shouldn't hate me![END]`

string_07BA45 `[DEF]You're the town hero![N]I'll make food for you.[N]Today, fried alligator![N]It's famous in Ogikubo![END]`

string_07BA92 `[DEF]It's hard to cook![N]I'm sweating like a pig![END]`