---------------------------------------------

actor_099B7F [
  actor < #00, #00, #49, #80, #00, {

  code_099B84:
    COP [solid_on]
    COP [set_interact] ( &code_099BA4 )
    COP [set_move_profile] ( #01 )

  code_099B8D:
    COP [mark_resume]
    COP [wait_facing_anim] ( #08, &code_099B8D )
    COP [wander_rect_anim] ( #0C, #08, #13, #1A, #05, #04 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_099B8D
} >
]

code_099BA4 {
    COP [branch_if_flag] ( #$80AE, &code_099BCC )
    COP [branch_if_flags] ( #$10A4, #$00A6, &code_099BB7 )
    COP [show_dialog] ( &string_099BE5 )
    RTL 
}

code_099BB7 {
    COP [branch_if_flag] ( #$80A5, &code_099BC7 )
    COP [show_dialog] ( &string_099C2F )
    COP [choice_menu] ( #$0202, &code_list_099BD1 )
}

code_099BC7 {
    COP [show_dialog] ( &string_099D40 )
    RTL 
}

code_099BCC {
    COP [show_dialog] ( &string_099D6B )
    RTL 
}

code_list_099BD1 [
  &code_099BE0   ;00
  &code_099BD7   ;01
  &code_099BE0   ;02
]

code_099BD7 {
    COP [show_dialog] ( &string_099C6E )
    COP [set_flag] ( #$80A5 )
    RTL 
}

code_099BE0 {
    COP [show_dialog] ( &string_099CFB )
    RTL 
}

string_099BE5 `[DEF]Be quiet![N]The Chief spent our whole[N]budget on research, I[N]can't make a decent meal![END]`

string_099C2F `[DEF]Good timing![N]Have you got a minute?[N] Sure, I've got time.[N] No, I'm too busy.`

string_099C6E `[CLR]Good! We're short-handed,[N]it's a real problem.[N][PAL:2]Will you take some food[N]to R & D for me?[FIN][PAL:0]Say you're from Catering,[N]and they'll let you in.[N]Just do this for me![N][PAU:14]Oh! I'm so busy![END]`

string_099CFB `[CLR]Unbelievable![N]Kids these days have no[N]time for anything! They're[N]so rude! Don't go![END]`

string_099D40 `[DEF][PAL:2]R & D[PAL:0] is → from the[N]Lunchroom.[N]Don't get lost.[END]`

string_099D6B `[DEF]Recently no one's coming[N]to eat. They're afraid[N]of the ferocious mice.[FIN]I can't help feeding[N]the mice. They never[N]complain, and they're[N]so polite.[END]`