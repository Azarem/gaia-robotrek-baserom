?BANK 0C

?INCLUDE 'actor_0CECF0'

---------------------------------------------

actor_0CE4FC [
  actor < #01, #00, #68, #00, #00, {

  code_0CE501:
    COP [mark_resume]
    COP [branch_if_y_facing] ( #10, #01, &code_0CE50A )
    RTL 
} >
]

code_0CE50A {
    COP [gosub] ( &actor_0CECF0.code_0CED64 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0CE53E )
    COP [set_flag] ( #$8008 )
    COP [delay_frames] ( #$0032 )
    COP [show_dialog] ( &string_0CE5A2 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$000A )
    COP [show_dialog] ( &string_0CE655 )
    COP [set_flag] ( #$8009 )
    COP [gosub] ( &actor_0CECF0.code_0CED68 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

string_0CE53E `[DFT][TPL:12]Wait, Rask![N]You don't want to go[N]back to Choco!?[FIN]There are Tetron all[N]over on this planet?[N]Researchers can come here[N]from Choco.[END]`

string_0CE5A2 `[DFT][TPL:11]Sorry, [PAU:14]Cookie.[N][PAU:14]I knew from looking[N]at the Tetron...[FIN]Tetron would be that[N]way on this planet.[N]But I wanted to[N]come here...[FIN]There's a dream here.[N]Choco has no dreams...[N][PAU:14]No matter how long,[N]I'll keep looking...[END]`

string_0CE655 `[DFT][TPL:12]...[PAU:14]That's not the only[N][PAU:3C]reason.[PAU:14] I'll explain it[N]on Choco.[FIN]But...[PAU:14] I won't forget[N][PAU:14]about Tetron [PAU:14]and you...[END]`