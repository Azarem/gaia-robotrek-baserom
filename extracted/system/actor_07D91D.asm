---------------------------------------------

actor_07D91D [
  actor < #00, #00, #69, #00, #01, {

  code_07D922:
    COP [set_interact] ( &code_07D929 )
    COP [mark_resume]
    RTL 
} >
]

code_07D929 {
    COP [branch_if_map] ( #$0083, &code_07D934 )
    COP [show_dialog] ( &string_07D944 )
    RTL 
}

code_07D934 {
    COP [branch_if_flag] ( #$8095, &code_07D93F )
    COP [show_dialog] ( &string_07D9A6 )
    RTL 
}

code_07D93F {
    COP [show_dialog] ( &string_07DA2A )
    RTL 
}

string_07D944 `[DEF]This is Dr.Einst, the[N]great inventor.[N]I'm not in right now.[FIN]Leave a message [N]after the beep.[N][PAU:3C][N][PAL:3]Beeeeeep![PAL:0][END]`

string_07D9A6 `[DEF]So this is the way the[N]Shaman hears the[N]words of the Deity![FIN][PAL:2]...Hmmm?[FIN][PAL:2]The Deity's voice sounds[N]so young today! Must[N]be because of the[N]sacrifice.[END]`

string_07DA2A `[DEF] ...........[N] .....No response.[END]`