?BANK 07

?INCLUDE 'actor_07B409'
?INCLUDE 'actor_07CC9E'
?INCLUDE 'actor_07DD6B'
?INCLUDE 'village_relief_07B2DF'

---------------------------------------------

actor_07BEFE [
  actor < #00, #00, #49, #00, #00, {

  code_07BF03:
    COP [branch_if_flags] ( #$1368, #$00BD, &code_07BF93 )
    COP [branch_if_flags] ( #$10B0, #$0095, &code_07BF7E )
    COP [branch_if_flag] ( #$008D, &code_07BF3A )
    COP [branch_if_flags] ( #$1088, #$0084, &code_07BF47 )

  code_07BF21:
    COP [set_interact] ( &code_07BFB3 )

  code_07BF25:
    COP [branch_if_flags] ( #$1116, #$0117, &village_relief_07B2DF )
    COP [solid_on]
    COP [wait_facing] ( &code_07BF25 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_07BF25
} >
]

code_07BF3A {
    COP [teleport_xy_facing] ( #05, #0B, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_07BFD8 )
    BRA code_07BF25
}

code_07BF47 {
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_07C15F )
    COP [solid_off]
    COP [set_anim_spd_vy] ( #08, #02, #01 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vx] ( #0A, #02, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd_vy] ( #08, #06, #01 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$8084 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_07BF7E {
    COP [set_sprite_palette] ( #08 )
    COP [solid_on]
    COP [set_interact] ( &code_07BFE7 )

  code_07BF87:
    COP [wait_facing_anim] ( #0D, &code_07BF87 )
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    BRA code_07BF87
}

code_07BF93 {
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_07C19E )
    COP [set_flag] ( #$80BD )
    COP [unmask_input] ( #$FF50 )
    JMP $&code_07BF21
}

code_07BFB3 {
    COP [branch_if_companions] ( #$0002, &actor_07B409.code_07B499 )
    COP [branch_if_flags] ( #$11C0, #$0116, &actor_07CC9E.code_07CD5E )
    COP [branch_if_flag] ( #$8116, &actor_07CC9E.code_07CD40 )
    COP [branch_if_flag] ( #$8095, &code_07BFDD )
    COP [branch_if_flag] ( #$8084, &code_07BFE2 )
    COP [show_dialog] ( &string_07BFF6 )
    RTL 
}

code_07BFD8 {
    COP [show_dialog] ( &string_07C04A )
    RTL 
}

code_07BFDD {
    COP [show_dialog] ( &string_07C08E )
    RTL 
}

code_07BFE2 {
    COP [show_dialog] ( &string_07C124 )
    RTL 
}

code_07BFE7 {
    COP [branch_if_focus_id] ( #56, &code_07BFF1 )
    COP [show_dialog] ( &actor_07DD6B.string_07DE19 )
    RTL 
}

code_07BFF1 {
    COP [show_dialog] ( &string_07C08E )
    RTL 
}

string_07BFF6 `[DEF]This is the Shaman's home![N]The Shaman calmed the rage[N]of the Deity. He's great,[N]and has many tributes.[END]`

string_07C04A `[DEF]The Shaman isn't here![N]No one is allowed in his[N]house when he's not here![N]Go home![END]`

string_07C08E `[DEF]I made a big mistake.[N]The Shaman is truly a[N]bad man. I'm so ashamed.[END]`

string_07C0D0 `[DEF]The Shaman is at the[N]Elder's house. If the[N]Elder listens to him,[N]we'll all be changed back![END]`

string_07C124 `[DEF]I..I'm not scared![N]I believe in the Shaman![N]He's close to the Deity![END]`

string_07C15F `[DEF][N]Yaaaaaah![N][DLY:9]You!?[FIN][DLY:1]Oh, no![N]He's come back to life![N]A curse! A curse![DLY:0][END]`

string_07C19E `[DEF]Welcome back! The[N]Elder is waiting for you![N]Go, quickly![END]`