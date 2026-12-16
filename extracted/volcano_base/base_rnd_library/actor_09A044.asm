---------------------------------------------

actor_09A044 [
  actor < #00, #00, #49, #00, #00, {

  code_09A049:
    COP [solid_on]
    COP [set_interact] ( &code_09A05D )

  code_09A04F:
    COP [mark_resume]
    COP [wait_facing_anim] ( #10, &code_09A04F )
    COP [set_anim] ( #14 )
    COP [wait_anim_done]
    BRA code_09A04F
} >
]

code_09A05D {
    COP [show_dialog] ( &string_09A06F )
    COP [set_interact] ( &code_09A066 )
    RTL 
}

code_09A066 {
    COP [show_dialog] ( &string_09A0CC )
    COP [set_interact] ( &code_09A05D )
    RTL 
}

string_09A06F `[DEF]A handy-size [N][PAL:2]Man-to-Mouse Laser[PAL:0] is[N]my assignment...[N]What a stupid idea.[FIN][N]I'll finish it later.[END]`

string_09A0CC `[DEF]I haven't had a bath in[N]10 days, and my socks...!![N][PAU:1E]I want to sleep in my own[N]bed once in a while...[END]`