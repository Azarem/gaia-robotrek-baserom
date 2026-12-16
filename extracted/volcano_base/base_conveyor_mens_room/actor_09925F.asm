---------------------------------------------

actor_09925F [
  actor < #00, #00, #49, #00, #00, {

  code_099264:
    COP [gate_flag] ( #$8087 )
    COP [branch_if_flag] ( #$80AC, &code_0992AE )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0028 )
    COP [show_dialog] ( &string_099342 )
    COP [set_anim_spd] ( #09, #02 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #10 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_099493 )
    COP [set_anim_spd] ( #14, #10 )
    COP [wait_anim_frames]
    COP [solid_off]
    COP [set_anim_spd_vy] ( #18, #03, #01 )
    COP [wait_anim_frames]
    COP [solid_on]

  loc_0992A4:
    COP [show_dialog] ( &string_0994A5 )
    COP [choice_menu] ( #$0202, &code_list_0992CF )
} >
]

code_0992AE {
    COP [teleport_xy_facing] ( #0D, #1C, #00 )
    COP [solid_on_at] ( #FF, #01 )
    COP [solid_on_at] ( #01, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0992E9 )

  code_0992C1:
    COP [mark_resume]
    COP [wait_facing_anim] ( #00, &code_0992C1 )
    COP [set_anim] ( #14 )
    COP [wait_anim_done]
    BRA code_0992C1
}

code_list_0992CF [
  &code_0992DB   ;00
  &code_0992D5   ;01
  &code_0992DB   ;02
]

code_0992D5 {
    COP [show_dialog] ( &string_0994FC )
    BRA loc_0992A4
}

code_0992DB {
    COP [show_dialog] ( &string_099540 )
    COP [set_flag] ( #$80AC )
    COP [unmask_input] ( #$FF50 )
    BRA code_0992AE
}

code_0992E9 {
    COP [show_dialog] ( &string_0992EE )
    RTL 
}

string_0992EE `[DEF]The Chief made a[N][PAL:2]Mouse Machine[PAL:0].[N]You be careful.[FIN]And that [PAU:1E][N]conversation is [PAL:3]secret[PAL:0].[END]`

string_099342 `[DEF]I can't believe this is[N]South Isle. I have to work[N]in this dark Lab every[N]day. I can't stand it![FIN]But it's better than HQ.[N][PAU:A]Anyway, don't you think[N]the new boss is awful?[FIN]He holds a grudge against[N]Rococo, so he kidnaps[N]the villagers and makes[N]them work. [PAU:A]It's terrible.[FIN]But if you oppose him[N]you have to do[N][PAL:2]Toilet cleaning[PAL:0].[FIN]If you're bad, you'll[N]be changed into a[N][PAL:2]Mouse[PAL:0]![FIN][N]Gotta be careful.[END]`

string_099493 `[DEF][N][DLY:7]...........[DLY:0][END]`

string_0994A5 `[DEF]Hey! [PAU:A]Hey! [PAU:A]Hey![FIN]Did you hear us talking?[N]Plan to tell anyone?[N] I'm not saying.[N] I won't tell anyone.`

string_0994FC `[CLR]Please! Oh, please!![N]Keep it to yourself![N]We'll be turned into Mice![END]`

string_099540 `[CLR]Good....good![N][PAU:1E]Keep quiet and I'll put a[N][PAL:2]Stamp[PAL:0] on your hand![FIN]With one of these, you[N]can get into most parts[N]of the Lab.[N]But it's a [PAL:3]Secret[PAL:0].[FIN] [NAM:0] received a[N][PAL:2] Stamp [PAL:0][N] from the Soldier![END]`