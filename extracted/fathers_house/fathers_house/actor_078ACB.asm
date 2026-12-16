?INCLUDE 'chunk_018000'

---------------------------------------------

actor_078ACB [
  actor < #00, #00, #49, #80, #00, {

  code_078AD0:
    COP [gate_flag] ( #$8183 )
    COP [branch_if_flag] ( #$0172, &code_078B0A )

  code_078ADA:
    COP [solid_on]
    COP [set_interact] ( &code_078B3C )

  code_078AE0:
    COP [branch_if_flag] ( #$0023, &code_078AED )
    COP [branch_if_at_xy_facing] ( #07, #1C, #FF, &code_078AF8 )
} >
]

code_078AED {
    COP [wait_facing] ( &code_078AE0 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_078AE0
}

code_078AF8 {
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_pad_clear] ( #$0400, &code_078AE0 )
    COP [show_dialog] ( &string_079054 )
    COP [mark_resume]
    RTL 
}

code_078B0A {
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [solid_on]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_078BFE )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_078CDB )
    COP [queue_sfx_3] ( #13 )
    COP [set_flag] ( #$8001 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_078DB6 )
    JMP $&code_078ADA
}

code_078B3C {
    COP [branch_if_flags] ( #$1175, #$0024, &code_078B86 )
    COP [branch_if_flag] ( #$8023, &code_078B94 )
    COP [show_dialog] ( &string_078E70 )
    COP [claim_id] ( #4A, &code_078B81 )
    COP [show_dialog] ( &string_078F8F )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_078B6F
    RTL 

  loc_078B6F:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [set_flag] ( #$8023 )
    COP [unmask_input] ( #$FF50 )
    COP [set_resume] ( @code_078AED )
    RTL 
}

code_078B81 {
    COP [show_dialog] ( &string_078FAD )
    RTL 
}

code_078B86 {
    COP [show_dialog] ( &string_078FE4 )
    COP [set_interact] ( &code_078B8F )
    RTL 
}

code_078B8F {
    COP [show_dialog] ( &string_079028 )
    RTL 
}

code_078B94 {
    COP [branch_if_flag] ( #$8029, &code_078B9F )
    COP [branch_if_id_claimed] ( #65, &code_078BF5 )
}

code_078B9F {
    COP [show_dialog] ( &string_07908A )
    COP [choice_menu] ( #$0202, &code_list_078BAC )
    JMP $&code_078AE0
}

code_list_078BAC [
  &code_078BB2   ;00
  &code_078BB7   ;01
  &code_078BB2   ;02
]

code_078BB2 {
    COP [show_dialog] ( &string_079110 )
    RTL 
}

code_078BB7 {
    COP [show_dialog] ( &string_0790D7 )
    COP [choice_menu] ( #$0004, &code_list_078BC4 )
    JMP $&code_078AE0
}

code_list_078BC4 [
  &code_078BB2   ;00
  &code_078BCE   ;01
  &code_078BDB   ;02
  &code_078BE8   ;03
  &code_078BB2   ;04
]

code_078BCE {
    COP [show_dialog] ( &string_079134 )
    COP [choice_menu] ( #$0102, &code_list_078BAC )
    JMP $&code_078AE0
}

code_078BDB {
    COP [show_dialog] ( &string_079294 )
    COP [choice_menu] ( #$0102, &code_list_078BAC )
    JMP $&code_078AE0
}

code_078BE8 {
    COP [show_dialog] ( &string_07935F )
    COP [choice_menu] ( #$0102, &code_list_078BAC )
    JMP $&code_078AE0
}

code_078BF5 {
    COP [show_dialog] ( &string_078DCE )
    COP [set_flag] ( #$8029 )
    RTL 
}

string_078BFE `[DF2][TPL:8]How about it, Doctor?[N]A good salary, benefits,[N]and health insurance![FIN][TPL:2]It never changes![N]You [PAL:2]Hackers[PAL:0] area all alike.[N]What an evil bunch!![FIN][TPL:8]That's what you say, but[N]evil is good.[N]Evil is the job.[FIN]For our future we need[N]great inventors[N]with your kind of power![NXT]`

string_078CDB `[DF2][TPL:2]Hmmm...[PAU:1E]I appreciate your[N]interest, but I can't use[N]my inventions for evil.[FIN]I'll show you[N]my latest invention.[N]Want to know it is?[FIN][TPL:8]...Oh, [PAU:1E]a trumpet?[N]I remember... [N][PAU:1E]In high school[N]I was in the Band.[FIN][TPL:2]It's not just a trumpet,[N]you use it like this.[END]`

string_078DB6 `[DF2][TPL:8]Waa-a-a-a-a-a-h!![PAU:1E][DES]`

string_078DCE `[DEF][TPL:2]Oh, [NAM:0].[N]Huh? You have some[N]strange things.[FIN]That [PAL:2]Scrap[PAL:0].[N]This machine could[N]combine it into [N]various inventions.[FIN]Unexpected things[N]sometimes develop.[N]Don't worry about[N]making mistakes.[END]`

string_078E70 `[DEF][TPL:2]Oh, [NAM:0].[N]Wow! A [TPL:1C]![FIN]You must use it, too.[FIN]If you configure the[N][TPL:1C]'s [PAL:2]Status and Skill[N][PAL:0]with the Invention Machine,[FIN]you can make[N]the [TPL:1C] stronger.[FIN]What? Him? He's been[N]around lately.[N]A [PAL:2]Hacker[PAL:0] Soldier.[N]He's spying.[FIN]Inventions have a meaning[N]if they're useful. Using[N]them for evil is out of[N]the question.[FIN]You can have this.[N]A [PAL:2]Surprise Horn[PAL:0].[N]It's really loud. It[N]will be useful.[NXT]`

string_078F8F ` [NAM:0] received the[N][PAL:2] Surprise Horn[PAL:0]!`

string_078FAD `[DEF]...Your[N]inventory is full![N]I'll wait while you[N]straighten it up.[END]`

string_078FE4 `[DEF][TPL:2]What's the matter [NAM:0]?[FIN]...[PAU:3C]What?[N][PAU:1E]A Hacker Soldier?[N]...He was?[FIN]I'm glad you're safe.[N][JMP:&string_079028+M]`

string_079028 `[DEF][TPL:2][::]Nagisa worries when[N]you're late. Return[N]to Rococo.[END]`

string_079054 `[DEF][TPL:2]Since we're close,[N]let's visit your[N]ancestors' graves.[END]`

string_07908A `[DEF][TPL:2]While you're here.[FIN]Would you like me to tell[N]you about my inventions?[N] Please![N] No, thanks.`

string_0790D7 `[CLR]What subject?[N][PAU:28] Inventions[N] Combinations[N] Robots[N] Nothing`

string_079110 `[CLR][N]............OK.[N][PAU:3C]No, that's all right...[N][END]`

string_079134 `[CLR]To invent,[N][PAL:2]Inspiration[PAL:0] is needed.[N]There are many kinds.[N]First, [PAL:2]Reading[PAL:0].[FIN]You have seen the[N][PAL:2]Inventor's Friend[N][PAL:0]books haven't you?[N]You should read them.[FIN]Some of them may be hard[N]for you to understand[N]but eventually you'll[N]be able to.[FIN]And,[N][PAL:2]listen to other people.[N]Check out everything.[N][PAL:0]That's the first step.[FIN]In order to[N]buy [PAL:2]Materials[PAL:0], you need[N][PAL:2]GP[PAL:0]. Don't forget.[N]Inventions aren't free.[FIN][JMP:&string_07935F+M]`

string_079294 `[CLR]If you combine 2 of[N]your own Items with a [N][TPL:1A]'s equipment,[N]it's called [PAL:2]Combination[PAL:0].[FIN]Especially [PAL:2]Scraps[PAL:0] can[N]make lots of things.[N]The combination doesn't[N]need GP. Experiment.[FIN]If you combine new[N]and used weapons,[N]the new weapon will[N]have more power.[FIN][JMP:&string_07935F+M]`

string_07935F `[CLR][TPL:1C]s - Once created,[N]are very reliable.[FIN][TPL:1C]s - The Invention[N]Machine[N]creates up to 3.[FIN][TPL:1C]s - Once they're[N]created[N]you can power them up.[FIN][TPL:1C]s - Weapons and[N]other equipment[N]are made by combining.[FIN]With the Machine's[N][PAL:2]Program [PAL:0]changing the,[N][PAL:2]Special Attack[N][PAL:0]Program is possible.[FIN][TPL:1C]s - when HP is[N]low, a [PAL:2]Repair[N][PAL:0]will heal them.[FIN]With the Invention Machine,[N][PAL:2]Maintenance [PAL:0]can be done.[FIN]You can change robots[N]in battle [PAL:2][NAM:0][N][PAL:0]by using Command.[FIN][::]Want to hear more?[N] Yes, teach me.[N] No, no more.`