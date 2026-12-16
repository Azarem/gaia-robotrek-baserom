---------------------------------------------

actor_079D5E [
  actor < #00, #00, #49, #80, #00, {

  code_079D63:
    COP [gate_flag_expr] ( #$10D4, #$80D5 )
    COP [solid_on]
    COP [set_interact] ( &code_079D87 )

  loc_079D6F:
    COP [branch_if_flag] ( #$80D8, &code_079D7C )
    COP [set_anim] ( #0E )
    COP [wait_anim_done]
    BRA loc_079D6F
} >
]

code_079D7C {
    COP [set_interact] ( &code_079DA1 )

  loc_079D80:
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    BRA loc_079D80
}

code_079D87 {
    COP [branch_if_companions] ( #$0002, &code_079DBB )
    COP [branch_if_flag] ( #$80D6, &code_079D9C )
    COP [show_dialog] ( &string_079DC0 )
    COP [set_flag] ( #$80D6 )
    RTL 
}

code_079D9C {
    COP [show_dialog] ( &string_079E32 )
    RTL 
}

code_079DA1 {
    COP [branch_if_companions] ( #$0002, &code_079DBB )
    COP [branch_if_flag] ( #$80D5, &code_079DB6 )
    COP [show_dialog] ( &string_079E67 )
    COP [set_flag] ( #$80D5 )
    RTL 
}

code_079DB6 {
    COP [show_dialog] ( &string_07A00B )
    RTL 
}

code_079DBB {
    COP [show_dialog] ( &string_07A04F )
    RTL 
}

string_079DC0 `[DEF]M..m..Master!![N]It's me!! I was[N]the Hackers' leader,[N]now I'm just a crab![FIN]I've come a long way to[N]tell you something,[N]but now these kids[N]have caught me.[END]`

string_079E32 `[DEF]Please, do something.[N]I can't talk to[N]you this way![N]Ouch! Ouch![END]`

string_079E67 `[DEF]Thank you![N]You're a very[N]kind person. [PAU:1E]Sniff![FIN]It's about your [PAL:2]Father[PAL:0].[N]I heard[N]from a Hacker friend.[FIN]He's being forced to work[N]at [PAL:2]Hacker HQ[PAL:0].[N]That's what I heard.[FIN]Just like them. I don't[N]know what will happen...[N][PAU:28]You'd better go rescue[N]him as soon as you can![FIN][PAL:2]Hacker HQ[PAL:0], I went there for[N]my training trip.[N]I'll tell you the place.[N]Go now![FIN]Visit the house in the[N]North.[FIN]The fisherman there[N]can get to the island.[N][PAL:2]The Ship[PAL:0] will soon sail, as[N]I requested.[FIN]Hey![N][PAU:14]Please! Go quickly![N]Be sure to talk[N]to the fisherman.[END]`

string_07A00B `[DEF]Be sure to talk[N]to the fisherman.[N]It's cold there on the[N]mountain. Be careful![END]`

string_07A04F `[DEF]A mouse can't understand[N]a crab's mind.[N][PAU:1E]Hmmm...[END]`