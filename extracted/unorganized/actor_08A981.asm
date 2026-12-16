?BANK 08

---------------------------------------------

actor_08A981 [
  actor < #00, #00, #49, #00, #00, {

  code_08A986:
    COP [branch_if_map] ( #$816A, &code_08A99C )
    COP [branch_if_flags] ( #$1150, #$012F, &code_08A9AD )
    COP [branch_if_flags] ( #$1142, #$013A, &code_08A9AD )
} >
]

code_08A99C {
    COP [solid_on]
    COP [set_interact] ( &code_08A9FB )

  code_08A9A2:
    COP [wait_facing] ( &code_08A9A2 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08A9A2
}

code_08A9AD {
    COP [teleport_xy_facing] ( #07, #1D, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_08AA6D )

  code_08A9B8:
    COP [wait_facing] ( &code_08A9B8 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_08A9B8

  code_08A9C3:
    COP [request_map] ( #$0073, #00, #01, #07, #2E )
    COP [mark_resume]
    RTL 
}

code_08A9CE {
    COP [check_tile_down]
    LDA $30
    BEQ loc_08A9DF
    COP [wait_facing] ( &code_08A9CE )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_08A9CE

  loc_08A9DF:
    COP [set_interact] ( #$0000 )
    COP [solid_on_at] ( #01, #00 )
    COP [set_anim_vx] ( #07, #11 )
    COP [wait_anim_done]
    COP [solid_off_at] ( #FF, #00 )
    COP [set_flag] ( #$812E )
    COP [set_interact] ( &code_08AAB8 )
    BRA code_08A9B8
}

code_08A9FB {
    COP [branch_if_map] ( #$016A, &code_08AA34 )
    COP [branch_if_map] ( #$016D, &code_08AA24 )
    COP [switch_param] ( #02, #04, &code_08AA1F, &code_08AA14 )
    COP [show_dialog] ( &string_08AD2E )
    RTL 
}

code_08AA14 {
    COP [branch_if_flag] ( #$8134, &code_08AA2F )
    COP [show_dialog] ( &string_08ACEC )
    RTL 
}

code_08AA1F {
    COP [show_dialog] ( &string_08ACAC )
    RTL 
}

code_08AA24 {
    COP [branch_if_flag] ( #$8134, &code_08AA2F )
    COP [show_dialog] ( &string_08AC39 )
    RTL 
}

code_08AA2F {
    COP [show_dialog] ( &string_08AC72 )
    RTL 
}

code_08AA34 {
    COP [branch_if_companions] ( #$0002, &code_08AA68 )
    COP [branch_if_flag] ( #$812E, &code_08AA63 )
    COP [branch_if_flag] ( #$8139, &code_08AA63 )
    COP [branch_if_flag] ( #$8138, &code_08AA51 )
    COP [show_dialog] ( &string_08AACF )
    RTL 
}

code_08AA51 {
    COP [show_dialog] ( &string_08AADC )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8139 )
    LDA #$0100
    TRB $06
    RTL 
}

code_08AA63 {
    COP [show_dialog] ( &string_08AB8A )
    RTL 
}

code_08AA68 {
    COP [show_dialog] ( &string_08AABD )
    RTL 
}

code_08AA6D {
    COP [branch_if_flags] ( #$1150, #$0154, &code_08AA7F )
    COP [show_dialog] ( &string_08AB22 )
    COP [choice_menu] ( #$0202, &code_list_08AA84 )
}

code_08AA7F {
    COP [show_dialog] ( &string_08AB4E )
    RTL 
}

code_list_08AA84 [
  &code_08AA9E   ;00
  &code_08AA8A   ;01
  &code_08AA9E   ;02
]

code_08AA8A {
    COP [branch_if_flag] ( #$8150, &code_08AAAE )
    COP [show_dialog] ( &string_08ABB1 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_08A9C3 )
    RTL 
}

code_08AA9E {
    COP [branch_if_flag] ( #$8154, &code_08AAA9 )
    COP [show_dialog] ( &string_08ABE2 )
    RTL 
}

code_08AAA9 {
    COP [show_dialog] ( &string_08AC1A )
    RTL 
}

code_08AAAE {
    COP [show_dialog] ( &string_08ABC1 )
    COP [set_resume] ( @code_08A9CE )
    RTL 
}

code_08AAB8 {
    COP [show_dialog] ( &string_08ABC0 )
    RTL 
}

string_08AABD `[DEF][NAM:0]?[N]Stop joking.[END]`

string_08AACF `[DEF]Welcome to Choco.[END]`

string_08AADC `[DEF]Tira? She went walking[N][PAU:1E]with Gateau, then they[N]left in the spaceship...[N][PAU:1E]And?[END]`

string_08AB22 `[DEF]Are you ready?[N]I'll guide you...[N] Yeah.[N] Not yet.`

string_08AB4E `[DEF]I heard the story.[N]You're going to the[N]Fortress again. Tell me[N]when you're ready.[END]`

string_08AB8A `[DEF]I'm glad you're safe...[N]Take it easy[N]for a while.[END]`

string_08ABB1 `[CLR][N]I'll show you the way.[END]`

string_08ABC0 `[DEF]`

string_08ABC1 `[CLR]It's time to go.[N]I hope you're victorious.[END]`

string_08ABE2 `[CLR]I see. Let me know when[N]you're ready. I'll take[N]you to the spaceship.[END]`

string_08AC1A `[CLR]I see. Let me know when[N]you're ready.[END]`

string_08AC39 `[DEF]Princess Tira is waiting.[N]Go to the [PAL:2]HQ[PAL:0][N]behind this room.[END]`

string_08AC72 `[DEF]This is Headquarters.[N]Anti-Hacker strategy is[N]refined around the clock.[END]`

string_08ACAC `[DEF]This is the Lab.[N]Our scientists develop[N]weapons to use[N]against the Hackers.[END]`

string_08ACEC `[DEF]This is the Meeting Room.[N]Princess Tira is in the[N][PAL:2]HQ[PAL:0] behind here.[END]`

string_08AD2E `[DEF]This is the living space.[N]When escaping an attack[N]by the Fortress, people[N]live here.[END]`