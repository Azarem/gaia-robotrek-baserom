?BANK 07

---------------------------------------------

actor_07C6B3 [
  actor < #00, #00, #49, #00, #00, {

  code_07C6B8:
    COP [solid_on]
    COP [set_interact] ( &code_07C6E7 )

  code_07C6BE:
    COP [wait_facing] ( &code_07C6BE )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$800A, &code_07C6CF )
    BRA code_07C6BE
} >
]

code_07C6CF {
    COP [set_anim_spd] ( #02, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #00, #10 )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #10 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$000A )
    BRA code_07C6BE
}

code_07C6E7 {
    COP [branch_if_companions] ( #$0002, &code_07C772 )
    COP [branch_if_flags] ( #$11C0, #$0117, &code_07C75E )
    COP [branch_if_flags] ( #$10B6, #$00BC, &code_07C754 )
    COP [branch_if_flag] ( #$80B6, &code_07C759 )
    COP [branch_if_flag] ( #$8368, &code_07C74B )
    COP [branch_if_flag] ( #$8095, &code_07C73D )
    COP [branch_if_flag] ( #$808A, &code_07C746 )
    COP [branch_if_flag] ( #$8009, &code_07C726 )
    COP [branch_if_flag] ( #$8084, &code_07C72F )
    COP [show_dialog] ( &string_07C777 )
    RTL 
}

code_07C726 {
    COP [show_dialog] ( &string_07C7B4 )
    COP [set_flag] ( #$0009 )
    RTL 
}

code_07C72F {
    COP [show_dialog] ( &string_07C804 )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$8089 )
    RTL 
}

code_07C73D {
    COP [show_dialog] ( &string_07C90F )
    COP [set_flag] ( #$8097 )
    RTL 
}

code_07C746 {
    COP [show_dialog] ( &string_07CA2B )
    RTL 
}

code_07C74B {
    COP [show_dialog] ( &string_07CA76 )
    COP [set_flag] ( #$80B6 )
    RTL 
}

code_07C754 {
    COP [show_dialog] ( &string_07CB3D )
    RTL 
}

code_07C759 {
    COP [show_dialog] ( &string_07CB41 )
    RTL 
}

code_07C75E {
    COP [branch_if_flag] ( #$8116, &code_07C769 )
    COP [show_dialog] ( &string_07CB60 )
    RTL 
}

code_07C769 {
    COP [show_dialog] ( &string_07CC08 )
    COP [set_flag] ( #$8117 )
    RTL 
}

code_07C772 {
    COP [show_dialog] ( &string_07CC81 )
    RTL 
}

string_07C777 `[DEF]Welcome, visitors![N]I am the village elder![N]Everyone, welcome![END]`

string_07C7B4 `[DEF]I apologize to our[N]visitors, seeing such a[N]shameful thing. But [N]it's nothing! Forget it![END]`

string_07C804 `[DEF]The sacrifice returns![N]You are truly a messenger![N]Please, save our village![N]Listen to the Elder![FIN]The Deity is kind, but the[N]Shaman says if there's no[N]sacrifice he'll get mad,[N]and so will the Volcano![FIN]The Deity is demanding the[N]sacrifice of a [PAL:3]Pretty Girl[PAL:0].[N]But there are no pretty[N]girls in the village![END]`

string_07C90F `[DEF]You saved the village! You[N]are the Messenger! The [N]legend has been in the[N]Elder's family for ages![FIN]The Deity's messenger has[N]come. Take him to the[N]shrine where the treasure[N]is. The treasure is his![FIN]These two who serve[N]the Elder can open a[N]path to the shrine.[FIN]These two will take[N]you to the shrine. Please[N]go with them,[N]and accept the treasure.[END]`

string_07CA2B `[DEF]You are both brave!![N]But you'll be fine![N]You are a messenger![N]The Deity protects you![END]`

string_07CA76 `[DEF]You found the treasure![N]You've earned the greatest[N]name in the village![N]The name is[PAL:2] Baibai[PAL:0]![FIN][::]That lying Shaman is[N]headed for the ocean.[N][PAL:2]A Man at the Inn[N][PAL:0]says he saw him.[FIN]But now the village is[N]safe![N]And it's all[N]thanks to you!![END]`

string_07CB3D `[DEF][JMP:&string_07CA76+M]`

string_07CB41 `[DEF][TPL:1B][N]Your name will live[N]on this island![END]`

string_07CB60 `[DEF][TPL:1B][N]Welcome! The village is[N]in turmoil![FIN]It hasn't rained for so[N]long. The village is dry,[N]the people are thirsty.[FIN]Can't you use your[N]power to make it rain?[N]You're the Deity's[N]messenger, make it rain![END]`

string_07CC08 `[DEF][TPL:1B][N]You chanted,[N]and it rained![N]The villagers are happy![FIN]You're the hero of the[N]village! I thank you![N]Check out the two[N]boxes in the corner!![END]`

string_07CC81 `[DEF]Mr.Mouse![N]Welcome, welcome![END]`