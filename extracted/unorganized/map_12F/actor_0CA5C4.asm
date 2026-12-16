---------------------------------------------

actor_0CA5C4 [
  actor < #00, #00, #49, #00, #00, {

  code_0CA5C9:
    COP [solid_on]
    COP [set_interact] ( &code_0CA5E1 )

  code_0CA5CF:
    COP [wait_facing] ( &code_0CA5CF )
    COP [wander_rect] ( #00, #3E, #00, #3E )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0CA5CF
} >
]

code_0CA5E1 {
    COP [switch_param] ( #02, #10, &code_0CA5FA, &code_0CA612, &code_0CA617, &code_0CA608, &code_0CA60D, &code_0CA61C, &code_0CA621, &code_0CA626 )
    COP [show_dialog] ( &string_0CA863 )
    RTL 
}

code_0CA5FA {
    COP [show_dialog] ( &string_0CA62B )
    COP [set_interact] ( &code_0CA603 )
    RTL 
}

code_0CA603 {
    COP [show_dialog] ( &string_0CA672 )
    RTL 
}

code_0CA608 {
    COP [show_dialog] ( &string_0CA6B0 )
    RTL 
}

code_0CA60D {
    COP [show_dialog] ( &string_0CA6F0 )
    RTL 
}

code_0CA612 {
    COP [show_dialog] ( &string_0CA737 )
    RTL 
}

code_0CA617 {
    COP [show_dialog] ( &string_0CA776 )
    RTL 
}

code_0CA61C {
    COP [show_dialog] ( &string_0CA7AD )
    RTL 
}

code_0CA621 {
    COP [show_dialog] ( &string_0CA7F4 )
    RTL 
}

code_0CA626 {
    COP [show_dialog] ( &string_0CA823 )
    RTL 
}

string_0CA62B `[DEF]I don't have much time[N]or memory left. If K[N](Pen name) knew that[N]he would get mad.[END]`

string_0CA672 `[DEF]The weapon I recommend[N]would be[N]the [PAL:2]Suppon Hammer[PAL:0].[N]But they're hard to get.[END]`

string_0CA6B0 `[DEF]Kid, you're buffed out.[N]Why don't you try[N]making games at Quintet?[FIN]Find[N]a secretary, too.[END]`

string_0CA6F0 `[DEF]Everybody gives me a[N]bad time about my hair.[N][PAU:1E] ...Anyway, looking[N]forward to the next game![END]`

string_0CA737 `[DEF]I'm still in training,[N]but soon I'll make[N]my debut as[N]a female programmer.[END]`

string_0CA776 `[DEF]I started F1 gladly,[N]but now I've got a[N]throbbing toothache...[END]`

string_0CA7AD `[DEF]Recently I indulged[N]in the PC network[N]system... The phone[N]bill was awful...[END]`

string_0CA7F4 `[DEF]This game teaches boys[N]how to grow up[N]to be men![END]`

string_0CA823 `[DEF]Oh, this is terrible![N]I'm so busy![N]There aren't enough![N]chips! It's serious![END]`

string_0CA863 `[DEF]They just made a[N]partition in R & D.[N]Compared to that,[N]this is small.[END]`