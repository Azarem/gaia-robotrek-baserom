---------------------------------------------

actor_069FDB [
  actor < #00, #00, #69, #80, #00, {

  code_069FE0:
    COP [yield]
    COP [branch_if_flag] ( #$8030, &code_069FE0 )
    COP [branch_if_flag] ( #$850E, &code_069FF0 )
    BRA code_069FE0
} >
]

code_069FF0 {
    COP [solid_on_at] ( #00, #09 )

  loc_069FF4:
    COP [yield]
    COP [branch_if_flag] ( #$8004, &code_06A01E )
    COP [branch_if_in_rect] ( #7F, #$2828, #$292D, &code_06A007 )
    BRA loc_069FF4
}

code_06A007 {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8004 )
    COP [queue_sfx_2] ( #08 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_06A06B )
    COP [unmask_input] ( #$FF50 )
}

code_06A01E {
    COP [yield]
    COP [branch_if_at_xy_facing] ( #2B, #2C, #FF, &code_06A030 )
    COP [branch_if_at_xy_facing] ( #2B, #25, #FF, &code_06A03C )
    BRA code_06A01E
}

code_06A030 {
    COP [branch_if_pad_clear] ( #$0400, &code_06A01E )
    COP [show_dialog] ( &string_06A233 )
    BRA code_06A01E
}

code_06A03C {
    COP [solid_off_at] ( #00, #09 )
    COP [show_dialog] ( &string_06A09F )
    COP [choice_menu] ( #$0202, &code_list_06A04B )
    RTL 
}

code_list_06A04B [
  &code_06A051   ;00
  &code_06A05E   ;01
  &code_06A051   ;02
]

code_06A051 {
    COP [show_dialog] ( &string_06A18A )
    COP [delay_frames] ( #$001E )
    COP [set_flag] ( #$8030 )
    RTL 
}

code_06A05E {
    COP [show_dialog] ( &string_06A0FD )
    COP [delay_frames] ( #$001E )
    COP [set_flag] ( #$8030 )
    RTL 
}

string_06A06B `[DEF]Meta Crab! What are you[N]doing! It's time to[N]report! Hurry up![END]`

string_06A09F `[DEF][DLY:6]..... What??[N][DLY:0]You haven't fixed[N]the screen yet?[N]Well, that's OK.[FIN]The [TPL:0] - [N]have you found it?[N] Yes.[N] What do you mean?`

string_06A0FD `[CLR]Why didn't you report?[N][PAU:1E]Hmmm...[N][PAU:1E]You're always [N]making up stories![FIN]There's [TPL:0] in the Cave.[N]It's obvious! Let's look[N]really hard for it.[FIN]Make it snappy,[N]or I'll make crab stew[N]out of you![FIN][JMP:&string_06A18A+M]`

string_06A18A `[CLR]Are you asleep?[N]You're one of the[N]Hacker leaders![FIN]There's [TPL:0] in the Cave.[N]It's obvious! Let's look[N]really hard for it.[FIN]If you don't move, you'll[N]end up in a Crab Jar![FIN][::]Go when you understand.[N]Don't forget[N]the next information![END]`

string_06A233 `[DEF]Where are you going?[N]You must really think[N]you're someone important[N]to ignore me.[END]`