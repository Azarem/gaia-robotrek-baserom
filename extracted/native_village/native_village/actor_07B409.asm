?BANK 07

?INCLUDE 'actor_07CC9E'
?INCLUDE 'actor_07DD6B'
?INCLUDE 'village_relief_07B2DF'

---------------------------------------------

actor_07B409 [
  actor < #00, #00, #49, #00, #00, {

  code_07B40E:
    COP [solid_on]
    COP [branch_if_flags] ( #$10B0, #$0095, &code_07B450 )
    COP [set_interact] ( &code_07B463 )

  code_07B41C:
    COP [branch_if_flags] ( #$1116, #$0117, &village_relief_07B2DF )
    COP [wait_facing] ( &code_07B41C )
    COP [wander_rect] ( #00, #0D, #17, #19 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_07B41C

  code_07B436:
    LDA #$0030
    STA $30
    COP [camera_y_shake]
    COP [show_dialog] ( &string_07B4E3 )
    COP [unmask_input] ( #$FF50 )
    LDA #$0100
    TSB $06
    COP [set_flag] ( #$0002 )
    BRA code_07B41C
} >
]

code_07B450 {
    COP [set_sprite_palette] ( #08 )
    COP [set_interact] ( &code_07B49E )

  code_07B457:
    COP [wait_facing_anim] ( #0D, &code_07B457 )
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    BRA code_07B457
}

code_07B463 {
    COP [branch_if_companions] ( #$0002, &code_07B499 )
    COP [branch_if_flags] ( #$11C0, #$0116, &actor_07CC9E.code_07CD5E )
    COP [branch_if_flag] ( #$8095, &code_07B494 )
    COP [show_dialog] ( &string_07B4AD )
    COP [mask_input] ( #$FF50 )
    LDA #$0100
    TRB $06
    COP [set_resume] ( @code_07B436 )
    RTL 
}

code_07B48A {
    COP [show_dialog] ( &string_07B4E3 )
    RTL 
}

code_07B48F {
    COP [show_dialog] ( &string_07B510 )
    RTL 
}

code_07B494 {
    COP [show_dialog] ( &string_07B565 )
    RTL 
}

code_07B499 {
    COP [show_dialog] ( &string_07B5A8 )
    RTL 
}

code_07B49E {
    COP [branch_if_focus_id] ( #56, &code_07B4A8 )
    COP [show_dialog] ( &actor_07DD6B.string_07DE19 )
    RTL 
}

code_07B4A8 {
    COP [show_dialog] ( &string_07B510 )
    RTL 
}

string_07B4AD `[DEF]The Deity's in the[N]Volcano. But when he[N]gets mad, he's awful!![END]`

string_07B4E3 `[DEF]Terrible, terrible![N]The Deity is angry again![END]`

string_07B510 `[DEF]This is terrible! The[N]Shaman says it's the curse[N]of the Deity![FIN]Everyone's[N]been turned into mice![END]`

string_07B565 `[DEF]You saved the village![N]The Deity is happy, we're[N]all happy, everyone's[N]grateful to you![END]`

string_07B5A8 `[DEF]I've got no use for mice![N]Get away from me![END]`