?BANK 08

?INCLUDE 'actor_08B5F3'
?INCLUDE 'chunk_018000'

---------------------------------------------

actor_08B0BA [
  actor < #00, #00, #49, #00, #00, {

  code_08B0BF:
    COP [gate_flag] ( #$0134 )
    COP [solid_on]
    COP [set_interact] ( &code_08B0EB )

  code_08B0C9:
    COP [branch_if_flags] ( #$1001, #$0002, &code_08B0DC )
    COP [wait_facing] ( &code_08B0C9 )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    BRA code_08B0C9
} >
]

code_08B0DC {
    COP [show_dialog] ( &actor_08B5F3.string_08B647 )
    COP [set_flag] ( #$8002 )
    LDA #$0100
    TSB $06
    BRA code_08B0C9
}

code_08B0EB {
    COP [branch_if_flag] ( #$8150, &code_08B101 )
    COP [branch_if_flag] ( #$8138, &code_08B0FC )
    COP [show_dialog] ( &string_08B195 )
    RTL 
}

code_08B0FC {
    COP [show_dialog] ( &string_08B1FC )
    RTL 
}

code_08B101 {
    COP [branch_if_flag] ( #$8154, &code_08B190 )
    COP [branch_if_flag] ( #$8153, &code_08B17B )
    COP [show_dialog] ( &string_08B231 )
    COP [choice_menu] ( #$0202, &code_list_08B118 )
    RTL 
}

code_list_08B118 [
  &code_08B169   ;00
  &code_08B11E   ;01
  &code_08B169   ;02
]

code_08B11E {
    COP [branch_if_slots_below] ( #03, &code_08B172 )
    COP [claim_id] ( #58, &code_08B172 )
    COP [claim_id] ( #59, &code_08B172 )
    COP [claim_id] ( #5A, &code_08B172 )
    COP [show_dialog] ( &string_08B3C3 )
    COP [show_dialog] ( &string_08B3DE )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_08B152
    RTL 

  loc_08B152:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [show_dialog] ( &string_08B433 )
    LDA #$0100
    TRB $06
    COP [set_flag] ( #$8154 )
    COP [set_resume] ( @code_08B0C9 )
    RTL 
}

code_08B169 {
    COP [show_dialog] ( &string_08B480 )
    COP [set_flag] ( #$8153 )
    RTL 
}

code_08B172 {
    COP [show_dialog] ( &string_08B451 )
    COP [set_flag] ( #$8153 )
    RTL 
}

code_08B17B {
    COP [show_dialog] ( &string_08B4C2 )
    COP [choice_menu] ( #$0202, &code_list_08B185 )
}

code_list_08B185 [
  &code_08B18B   ;00
  &code_08B11E   ;01
  &code_08B18B   ;02
]

code_08B18B {
    COP [show_dialog] ( &string_08B4F4 )
    RTL 
}

code_08B190 {
    COP [show_dialog] ( &string_08B528 )
    RTL 
}

string_08B195 `[DEF]Thank you for this.[N]This [TPL:1A] Scrap[N]might give us some[N]interesting data.[FIN]But the [TPL:0][N]research comes first...[N]We'll need a little[N]time on this.[END]`

string_08B1FC `[DEF]He wanted the [TPL:0],[N]so I lent it to him.[N]Why did I do that?[END]`

string_08B231 `[DEF]Good timing.[N]Our secret weapon[N]is finished.[FIN]It will stop the reactor.[N]Let's call these things[N][PAL:2]Jar[PAL:0]s. OK?[FIN]In the film of the Engine[N]Room there were[N][PAL:2]3 reactors with a jar[N]in front of each one[PAL:0].[FIN]If the [PAL:2]red, yellow, blue[N][PAL:0]jars are arranged in order[N]the engine will stop.[FIN]...So, [NAM:0],[N]I need this.[N][PAU:1E]There are no materials[N]for a ship on Choco.[FIN][NAM:0], you have[N]a spaceship, I've heard.[N]And you've been in[N]the Fortress.[FIN]Could you go there and[N]set up the jars?[N] Easy![N] No way!!`

string_08B3C3 `[CLR]Really! I'll give you[N]the 3 jars.[NXT]`

string_08B3DE `[DEF] [NAM:0] took the[N][PAL:2] Red Jar[PAL:0]![FIN] [NAM:0] took the[N][PAL:2] Blue Jar[PAL:0]![FIN] [NAM:0] took the [N][PAL:2] Yellow Jar[PAL:0]!`

string_08B433 `[DEF]Hey! [PAU:1E]Did you hear?[N]He's gonna go![END]`

string_08B451 `[CLR]Really?! But your[N]inventory's full![N]You can't have them![N]Ha ha ha.[END]`

string_08B480 `[CLR]...Really, [PAU:1E]That's right.[N]It might be too much[N]to ask from you.[N][PAU:1E]...I'm sorry.[END]`

string_08B4C2 `[DEF]This is [NAM:0].[N][PAU:14]Can I help you?[N] I'll cooperate.[N] No, thanks!`

string_08B4F4 `[CLR]Really...[N][PAU:1E]Uhmmm...[PAU:1E] If you [N]change your mind[N]Let me know.[END]`

string_08B528 `[DEF][PAL:2]Red jar to Red Reactor,[N]Yellow to Yellow Reactor,[N]Blue to Blue Reactor.[N][PAL:0]Line them up like that.[FIN][PAL:2]Red - Yellow - Blue.[N][PAL:0]Set them that way, and[N]the engine will shut down.[FIN]If you make a mistake[N]you can take them back[N]and start over.[END]`