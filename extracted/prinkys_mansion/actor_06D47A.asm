---------------------------------------------

actor_06D47A [
  actor < #00, #00, #69, #80, #00, {

  code_06D47F:
    COP [set_interact] ( &code_06D486 )

  loc_06D483:
    COP [mark_resume]
    RTL 
} >
]

code_06D486 {
    COP [queue_player_script] ( #06, &code_06D48C )
    RTL 
}

code_06D48C {
    COP [branch_if_map] ( #$0053, &code_06D4B0 )
    COP [branch_if_map] ( #$0058, &code_06D4AA )
    COP [branch_if_map] ( #$004E, &code_06D4A4 )
    COP [show_dialog] ( &string_06D4B6 )
    BRA loc_06D483
}

code_06D4A4 {
    COP [show_dialog] ( &string_06D5AD )
    BRA loc_06D483
}

code_06D4AA {
    COP [show_dialog] ( &string_06D691 )
    BRA loc_06D483
}

code_06D4B0 {
    COP [show_dialog] ( &string_06D7F7 )
    BRA loc_06D483
}

string_06D4B6 `[DEF][PAL:2] My Wonderful Life[N] Volume 1[N][N] by Count Prinky[FIN]“The house is finished.[N] So I've decided to start[N] writing my memoirs.[FIN] I had a different site[N] chosen, but something in[N] that spot seems to[N] keep people away.[FIN] The boy I met, went[N] there with no problem.[N] Actually, there are many[N] mysterious things here.”[PAL:0][END]`

string_06D5AD `[DEF][PAL:2] My Wonderful Life[N] Volume 2[N][N] by Count Prinky[FIN]“Today a guest came to[N] visit. I met him in the[N] woods.[FIN] A blond-haired[N] kid who looked[N] a lot like me.[FIN] I've commissioned him to[N] build me a [PAL:3]Clock Tower[PAL:2].[N] He's good at making[N] trick devices.”[PAL:0][END]`

string_06D691 `[DEF][PAL:2] My Wonderful Life[N]   Volume 3[N][N] by Count Prinky[FIN]“Rask is finished[N] building the[N] Clock Tower.[N] He did a great job.[FIN] On the top floor he[N] put a blond-haired[N] doll that's coordinated[FIN] with the movement[N] of the clock.[FIN] I gave the name[N][PAL:3] Mamurana[PAL:2] to the doll.[N][PAU:14] Igor just scowled.[N][PAU:14] That was rude![FIN] Rask wants me to hide a[N] stone in the mansion.[N] I...[PAU:3C]Oh, well,[N][PAU:1E] no sense writing it..”[PAL:0][END]`

string_06D7F7 `[DEF][PAL:2] My Wonderful Life[N]   Volume 4[N][N] by Count Prinky[FIN]“There are many[N] mysterious things in[N] this land. With[N] my body gone,[FIN] I'm just kept writing.[FIN] I couldn't hide Rask's[N] stone in there.[N] I can't rest thinking[N] about that evil thing.[FIN] Rask said the boy[N] would come to pick up[N] the stone.[FIN] I wonder[N] if he will be able[N] to defeat it.”[END]`