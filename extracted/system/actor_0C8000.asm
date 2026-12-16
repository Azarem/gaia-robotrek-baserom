?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0C8000 [
  actor < #00, #00, #49, #00, #00, {

  code_0C8005:
    COP [gate_flag_expr] ( #$101B, #$001D )
    COP [solid_on]
    COP [set_interact] ( &code_0C827A )
    COP [branch_if_flags] ( #$1021, #$0034, &code_0C80E6 )
    COP [branch_if_flags] ( #$1027, #$0047, &code_0C8106 )
    COP [branch_if_flags] ( #$1169, #$016C, &code_0C8120 )
    COP [branch_if_flags] ( #$1130, #$0133, &code_0C81F8 )
    COP [branch_if_flags] ( #$112D, #$0129, &code_0C81F8 )
    COP [branch_if_flag] ( #$801D, &code_0C8140 )
    COP [solid_on_at] ( #05, #02 )

  code_0C8043:
    COP [wait_facing] ( &code_0C8043 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #0B, #39, #FF, &code_0C806A )
    COP [branch_if_flags] ( #$1020, #$001B, &code_0C8061 )
    COP [branch_if_flag] ( #$81AB, &code_0C8043 )
} >
]

code_0C8061 {
    COP [branch_if_at_xy_facing] ( #07, #3C, #FF, &code_0C8076 )
    BRA code_0C8043
}

code_0C806A {
    COP [branch_if_pad_clear] ( #$0800, &code_0C8043 )
    COP [show_dialog] ( &string_0C84A0 )
    BRA code_0C8043
}

code_0C8076 {
    COP [solid_on_at] ( #01, #07 )
    COP [branch_if_pad_clear] ( #$0400, &code_0C8043 )
    COP [branch_if_flag] ( #$8019, &code_0C8098 )
    COP [branch_if_flag] ( #$8020, &code_0C8092 )
    COP [show_dialog] ( &string_0C8461 )
    BRA code_0C8043
}

code_0C8092 {
    COP [show_dialog] ( &string_0C8822 )
    BRA code_0C8043
}

code_0C8098 {
    COP [show_dialog] ( &string_0C8483 )
    BRA code_0C8043

  code_0C809E:
    COP [solid_off_at] ( #05, #02 )
    COP [solid_off_at] ( #01, #07 )
    COP [solid_off]
    STZ $30

  loc_0C80AA:
    COP [walk_seeks] ( #00, #03, #04, #11 )
    COP [wait_anim_done]
    BRA loc_0C80AA

  loc_0C80B4:
    COP [walk_to_y] ( #04, #11, #3A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0C80B4

  loc_0C80C1:
    COP [walk_to_x] ( #07, #11, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0C80C1

  loc_0C80CE:
    COP [walk_to_y] ( #04, #11, #37 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0C80CE

  loc_0C80DB:
    COP [unmask_input] ( #$FFF0 )
    COP [set_flag] ( #$801B )
    COP [destroy_self]
    RTL 
}

code_0C80E6 {
    COP [branch_if_flag] ( #$8032, &code_0C8140 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0C86A1 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8032 )
    BRA code_0C8140
}

code_0C8106 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0C85D3 )
    COP [set_flag] ( #$8047 )
    COP [unmask_input] ( #$FF50 )
    BRA code_0C8140
}

code_0C8120 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0C862E )
    COP [set_flag] ( #$816C )
    COP [set_flag] ( #$8326 )
    COP [set_flag] ( #$83CB )
    COP [unmask_input] ( #$FF50 )
}

code_0C8140 {
    COP [yield]
    COP [wait_facing] ( &code_0C8140 )
    COP [branch_y_3way] ( #$0010, &code_0C816E, &code_0C8150, &code_0C8175 )
}

code_0C8150 {
    COP [branch_x_3way] ( #$0010, &code_0C818C, &code_0C815A, &code_0C8193 )
}

code_0C815A {
    COP [branch_y_3way] ( #$0000, &code_0C816E, &code_0C8164, &code_0C8175 )
}

code_0C8164 {
    COP [branch_x_3way] ( #$0000, &code_0C818C, &code_0C8140, &code_0C8193 )
}

code_0C816E {
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0C8140
}

code_0C8175 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flags] ( #$101D, #$0022, &code_0C819A )
    COP [branch_if_flags] ( #$1048, #$0184, &code_0C819A )
    BRA code_0C8140
}

code_0C818C {
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    BRA code_0C8140
}

code_0C8193 {
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_0C8140
}

code_0C819A {
    COP [solid_on_at] ( #01, #07 )
    COP [branch_if_at_xy_facing] ( #07, #3C, #FF, &code_0C81A7 )
    BRA code_0C8140
}

code_0C81A7 {
    COP [branch_if_pad_clear] ( #$0400, &code_0C8140 )
    COP [branch_if_flag] ( #$8022, &code_0C81E9 )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8022 )
    COP [queue_sfx_3] ( #28 )
    COP [delay_frames] ( #$0050 )
    COP [show_dialog] ( &string_0C84C6 )
    COP [solid_off_at] ( #01, #07 )
    COP [choice_menu] ( #$0102, &code_list_0C81D0 )
}

code_list_0C81D0 [
  &code_0C81DE   ;00
  &code_0C81D6   ;01
  &code_0C81DE   ;02
]

code_0C81D6 {
    COP [save_game]
    COP [show_dialog] ( &string_0C8540 )
    BRA loc_0C81E2
}

code_0C81DE {
    COP [show_dialog] ( &string_0C8518 )

  loc_0C81E2:
    COP [unmask_input] ( #$FF50 )
    JMP $&code_0C8140
}

code_0C81E9 {
    COP [show_dialog] ( &string_0C8559 )
    COP [solid_off_at] ( #01, #07 )
    COP [set_flag] ( #$8184 )
    JMP $&code_0C8140
}

code_0C81F8 {
    COP [solid_on_at] ( #01, #07 )

  code_0C81FC:
    COP [wait_facing] ( &code_0C81FC )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8133, &code_0C821C )
    COP [branch_if_flags] ( #$1129, #$0131, &code_0C81FC )
    COP [branch_if_at_xy_facing] ( #07, #3C, #FF, &code_0C8222 )
    BRA code_0C81FC
}

code_0C821C {
    COP [solid_off_at] ( #01, #07 )
    BRA code_0C81FC
}

code_0C8222 {
    COP [branch_if_pad_clear] ( #$0400, &code_0C81FC )
    COP [branch_if_flags] ( #$1131, #$0133, &code_0C8274 )
    COP [mask_input] ( #$FF50 )
    COP [queue_sfx_2] ( #23 )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$0005 )
    COP [queue_sfx_3] ( #23 )
    LDA #$001E
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$0005 )
    COP [queue_sfx_2] ( #23 )
    LDA #$003C
    STA $30
    COP [camera_y_shake]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0C88C1 )
    COP [solid_off_at] ( #01, #07 )
    COP [set_flag] ( #$8129 )
    COP [set_flag] ( #$812B )
    COP [unmask_input] ( #$FF50 )
    BRA code_0C81FC
}

code_0C8274 {
    COP [show_dialog] ( &string_0C8451 )
    BRA code_0C81FC
}

code_0C827A {
    COP [branch_if_flag] ( #$801D, &code_0C82C2 )
    COP [branch_if_flag] ( #$8019, &code_0C82B4 )
    COP [branch_if_flag] ( #$8020, &code_0C82AF )
    COP [branch_if_flag] ( #$8014, &code_0C82AA )
    COP [branch_if_flag] ( #$81AB, &code_0C82A5 )
    COP [show_dialog] ( &string_0C8705 )
    COP [solid_off_at] ( #01, #07 )
    COP [set_flag] ( #$81AB )
    RTL 
}

code_0C82A5 {
    COP [show_dialog] ( &string_0C8785 )
    RTL 
}

code_0C82AA {
    COP [show_dialog] ( &string_0C87F1 )
    RTL 
}

code_0C82AF {
    COP [show_dialog] ( &string_0C8822 )
    RTL 
}

code_0C82B4 {
    COP [show_dialog] ( &string_0C8856 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0C809E )
    RTL 
}

code_0C82C2 {
    PHB 
    COP [gosub_far] ( @code_0C82CA )
    PLB 
    RTL 
}

code_0C82CA {
    LDA $0ECE
    BNE loc_0C82EE
    SEP #$20
    LDA #$^string_0C88FE
    PHA 
    PLB 
    REP #$20
    LDA $05B0
    BIT #$0001
    BNE loc_0C82EE
    BIT #$0008
    BEQ loc_0C82FE
    COP [show_dialog_now] ( &string_0C88FE )
    COP [choice_menu_no_bank] ( #$0202, &code_list_0C82F0 )

  loc_0C82EE:
    COP [return_far]
}

code_list_0C82F0 [
  &code_0C8304   ;00
  &code_0C82F6   ;01
  &code_0C830B   ;02
]

code_0C82F6 {
    COP [save_game]
    COP [show_dialog_now] ( &string_0C8932 )
    COP [return_far]

  loc_0C82FE:
    COP [show_dialog_now] ( &string_0C8957 )
    COP [return_far]
}

code_0C8304 {
    COP [show_dialog_far] ( ^chunk_018000.string_01CE1F, &chunk_018000.string_01CE1F )
    COP [return_far]
}

code_0C830B {
    COP [branch_if_flags] ( #$11A3, #$0160, &code_0C8433 )
    COP [branch_if_flags] ( #$112F, #$01A3, &code_0C842D )
    COP [branch_if_flags] ( #$111C, #$0113, &code_0C8427 )
    COP [branch_if_flags] ( #$119C, #$03D1, &code_0C8421 )
    COP [branch_if_flags] ( #$10E5, #$00FA, &code_0C841B )
    COP [branch_if_flags] ( #$10CC, #$00CB, &code_0C8415 )
    COP [branch_if_flags] ( #$10C0, #$00C2, &code_0C840F )
    COP [branch_if_flags] ( #$10AB, #$00BA, &code_0C8409 )
    COP [branch_if_flags] ( #$116C, #$0080, &code_0C83EB )
    COP [branch_if_flags] ( #$1069, #$006A, &code_0C8403 )
    COP [branch_if_flags] ( #$1361, #$0069, &code_0C83F7 )
    COP [branch_if_flags] ( #$1184, #$004A, &code_0C83E5 )
    COP [branch_if_flags] ( #$11CE, #$002E, &code_0C83D9 )
    COP [branch_if_flags] ( #$1182, #$0183, &code_0C83D3 )
    COP [branch_if_flags] ( #$1033, #$0035, &code_0C83CD )
    COP [branch_if_flags] ( #$1340, #$001F, &code_0C83C1 )
    COP [branch_if_flag] ( #$0023, &code_0C83BB )
    COP [branch_if_flag] ( #$80F3, &code_0C844B )
    COP [branch_if_flag] ( #$834B, &code_0C8445 )
    COP [branch_if_flag] ( #$81CF, &code_0C83F1 )
    COP [branch_if_flag] ( #$8080, &code_0C843F )
    COP [branch_if_flag] ( #$81B9, &code_0C8439 )
    COP [branch_if_flag] ( #$8340, &code_0C83C7 )

  code_0C83B5:
    COP [show_dialog_now] ( &string_0C89CC )
    COP [return_far]
}

code_0C83BB {
    COP [show_dialog_now] ( &string_0C8983 )
    COP [return_far]
}

code_0C83C1 {
    COP [show_dialog_now] ( &string_0C8A21 )
    COP [return_far]
}

code_0C83C7 {
    COP [show_dialog_now] ( &string_0C8A78 )
    COP [return_far]
}

code_0C83CD {
    COP [show_dialog_now] ( &string_0C8ABB )
    COP [return_far]
}

code_0C83D3 {
    COP [show_dialog_now] ( &string_0C8AFB )
    COP [return_far]
}

code_0C83D9 {
    COP [branch_if_flag] ( #$802F, &code_0C83B5 )
    COP [show_dialog_now] ( &string_0C8B1E )
    COP [return_far]
}

code_0C83E5 {
    COP [show_dialog_now] ( &string_0C8B72 )
    COP [return_far]
}

code_0C83EB {
    COP [show_dialog_now] ( &string_0C8BB2 )
    COP [return_far]
}

code_0C83F1 {
    COP [show_dialog_now] ( &string_0C8BF6 )
    COP [return_far]
}

code_0C83F7 {
    COP [branch_if_flag] ( #$8069, &code_0C8445 )
    COP [show_dialog_now] ( &string_0C8C41 )
    COP [return_far]
}

code_0C8403 {
    COP [show_dialog_now] ( &string_0C8C6B )
    COP [return_far]
}

code_0C8409 {
    COP [show_dialog_now] ( &string_0C8CB6 )
    COP [return_far]
}

code_0C840F {
    COP [show_dialog_now] ( &string_0C8CFA )
    COP [return_far]
}

code_0C8415 {
    COP [show_dialog_now] ( &string_0C8D3B )
    COP [return_far]
}

code_0C841B {
    COP [show_dialog_now] ( &string_0C8D77 )
    COP [return_far]
}

code_0C8421 {
    COP [show_dialog_now] ( &string_0C8DAE )
    COP [return_far]
}

code_0C8427 {
    COP [show_dialog_now] ( &string_0C8DFB )
    COP [return_far]
}

code_0C842D {
    COP [show_dialog_now] ( &string_0C8E39 )
    COP [return_far]
}

code_0C8433 {
    COP [show_dialog_now] ( &string_0C8E79 )
    COP [return_far]
}

code_0C8439 {
    COP [show_dialog_now] ( &string_0C8EC4 )
    COP [return_far]
}

code_0C843F {
    COP [show_dialog_now] ( &string_0C8F0C )
    COP [return_far]
}

code_0C8445 {
    COP [show_dialog_now] ( &string_0C8F58 )
    COP [return_far]
}

code_0C844B {
    COP [show_dialog_now] ( &string_0C8FA7 )
    COP [return_far]
}

string_0C8451 `[DEF][TPL:2][NAM:0][PAU:1E] Come here.[END]`

string_0C8461 `[DF5][TPL:1][NAM:0].[N]Leaving without saying[N]anything?[END]`

string_0C8483 `[DF5][TPL:1][NAM:0] Come here.[N]I still need to talk.[END]`

string_0C84A0 `[DF5][TPL:1][NAM:0].[N]Quit stalling.[N]Go and see the Mayor.[END]`

string_0C84C6 `[DF5][TPL:1]I just tested it.[N][PAU:A]The Transceiver[N]seems to be working.[FIN]Want to save??[N] Yes.[N] Not yet.`

string_0C8518 `[CLR]I see.[N]Take care. Call me if[N]you have any trouble.[END]`

string_0C8540 `[CLR][PAU:30]Yes I saved.[N]Take care..[END]`

string_0C8559 `[DF5][TPL:1]You know, [NAM:0].[PAL:2] Kurogane[N][PAL:0]went out for a walk,[N]and hasn't come back...[FIN]I thought your [PAL:2]Father's[N]House [PAL:0]would be a good[N]place to check.[N]Will you look??[END]`

string_0C85D3 `[DF5][TPL:1]Welcome back, [NAM:0].[N]A cute customer[N]is waiting for you.[FIN]He need's to talk to[N]you. He's a[N]well-behaved kid.[END]`

string_0C862E `[DF5][TPL:1]Hello, [NAM:0].[N]A letter came for you.[FIN][PAL:2]Residents - Invitation[N]to tropical South Isle.[N]Setting sail from harbor![N][PAL:0]That's all it said.[END]`

string_0C86A1 `[DF5][TPL:1]Welcome, [NAM:0].[N]I heard you saved the[N]children.[FIN]The Mayor wants you to[N]come to his house. He[N]wants to thank you.[N][PAU:1E]See you later.[END]`

string_0C8705 `[DF5][TPL:1]Good morning [NAM:0].[FIN]You look tired from[N]moving. At least[N]everything's unpacked now.[FIN]Today you should[N][PAL:2]pay your respects[PAL:0] to[N]the Mayor.[FIN][JMP:&string_0C8785+M]`

string_0C8785 `[DF5][TPL:1][::]He's in the big building.[N]It is located[N][PAL:2]↑ from here [PAL:0]right now.[FIN]When you're through,[N]come straight back here.[N]Don't wander around.[END]`

string_0C87F1 `[DF5][TPL:1]Your father is thinking[N]of going back to the[N]house in the suburbs.[END]`

string_0C8822 `[DF5][TPL:1]First you have to read[N]this book.[FIN]You can't go out until[N]you're finished![END]`

string_0C8856 `[DF5][TPL:1]Did you read it?[N]Come this way, I want[N]to show you something.[END]`

string_0C8885 `[DF5][TPL:1][NAM:0][PAU:28]don't do too much.[FIN]You can't gp out unless[N]your father gives[N]his permission.[END]`

string_0C88C1 `[DF5][TPL:1]Wow... An earthquake.[N][PAU:28][NAM:0][PAU:1E], it's OK to go out.[N]Be careful.[END]`

string_0C88FE `[DF5][TPL:1]What's the matter, [NAM:0]?[N] I would like to save.[N] Give me a hint.`

string_0C8932 `[CLR][PAU:30]OK, it's saved.[N]Don't worry.[N]Keep going.[END]`

string_0C8957 `[DF5][PAL:2][N] It's too noisy, I can't[N] use the transceiver.[PAL:0][END]`

string_0C8983 `[CLR]Your father went back[N][PAL:2]to the suburbs.[N][PAL:0]Be careful of the[N][PAL:2]Hackers[PAL:0] if you go out.[END]`

string_0C89CC `[CLR]With more experience[N]you'll be able to read[N]books and get hints[N]on inventing.[PAU:1E] Work hard.[END]`

string_0C8A21 `[CLR]You should search[N]the cave...[FIN]The shock of the[N]explosion must[N]have opened up[N]an entrance somewhere.[END]`

string_0C8A78 `[CLR]Try combining things you[N]find using the Invention[N]Machine. They could turn[N]out to be useful.[END]`

string_0C8ABB `[CLR]If you're looking for[N]Carl try the cave again.[N]Maybe in a different[N]place than before.[END]`

string_0C8AFB `[CLR]Please visit my[N]house.[N]Your father is waiting.[END]`

string_0C8B1E `[CLR]There's a guard there?[N][PAU:1E]Try getting his attention.[N]Maybe with a loud noise.[N][PAU:1E]Make a loud noise.[END]`

string_0C8B72 `[CLR]I'm worried about[N]Kurogane. I don't think[N]she's at your father's[N]house. Would you check?[END]`

string_0C8BB2 `[CLR][PAL:2]The boat leaves from the[N]harbor next to Rococo.[N][PAL:0]You need some rest.[N]Why not go?[END]`

string_0C8BF6 `[CLR]There are enemies whose[N]forms you can't see.[N]Try the [PAL:2]Chameleon Glasses[N][PAL:0]In suspicious places.[END]`

string_0C8C41 `[CLR]Don't you care about the[N]Count's story?[N]Could something have[N]happened to Mint?[END]`

string_0C8C6B `[CLR]That Soldier must be a[N]coward. Is there a way[N]to scare him? Maybe[N]the circuit breaker...[END]`

string_0C8CB6 `[CLR]Destroy the Earthquake[N]Device for the villagers.[N]Is there someone who[N]knows the way?[END]`

string_0C8CFA `[CLR]Calm down, [NAM:0].[N]First you need a chance[N]to escape. Are there any[N]Items you can use?[END]`

string_0C8D3B `[CLR]There must be a key to[N]the room the Mayor's in.[N]Did you check the room[N]that the fake Mayor's in?[END]`

string_0C8D77 `[CLR]Your father may have lost[N]his memory.[N]First you have to find a[N]way to get it back.[END]`

string_0C8DAE `[CLR]When you go to a place[N]you don't know,[FIN]listen to the people[N]you meet. You might[N]find out what to do.[END]`

string_0C8DFB `[CLR]Can we use a Repair[N]on Napolean? Show it[N]to him and see[N]what happens.[END]`

string_0C8E39 `[CLR]The Jars are arranged[N]Red, Yellow, Blue.[N][NAM:0], stay calm.[N]Persevere.[END]`

string_0C8E79 `[CLR]An Engine Room explosion[N]might open a path to[N]the back of the Fortress.[N][NAM:0], keep going.[END]`

string_0C8EC4 `[CLR]The Scraps each have[N]different characteristics.[N]Look at the combinations[N]and remember them.[END]`

string_0C8F0C `[CLR]By combining more than[N]one weapon, or the same[N]kind of weapon,[FIN]you can make[N]a higher level weapon.[END]`

string_0C8F58 `[CLR]Some enemies aren't[N]affected by some weapons[N]or attacks. Try all kinds[N]of weapons.[END]`

string_0C8FA7 `[CLR]If your enemy has a lot[N]of evasion power, try[N]increasing your Robot's[N]defense power.[END]`