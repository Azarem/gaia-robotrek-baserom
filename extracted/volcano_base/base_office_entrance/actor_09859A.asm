?BANK 09

---------------------------------------------

actor_09859A [
  actor < #00, #00, #69, #00, #01, {

  code_09859F:
    COP [branch_if_flag] ( #$8093, &code_0985E6 )

  loc_0985A5:
    COP [set_interact] ( &code_0985EE )
    COP [solid_on]

  code_0985AB:
    COP [yield]
    COP [branch_if_flag] ( #$8087, &code_0985AB )
    COP [branch_if_at_xy_facing] ( #05, #13, #01, &code_0985BC )
    BRA code_0985AB
} >
]

code_0985BC {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_09860D )
    COP [set_tile_at] ( #00, #$F500 )
    COP [queue_sfx_2] ( #10 )
    COP [delay_frames] ( #$001E )
    COP [set_flag] ( #$8001 )
    COP [wait_flag] ( #$0002 )
    COP [queue_sfx_2] ( #10 )
    COP [set_tile_at] ( #00, #$F400 )
    COP [set_flag] ( #$8087 )
    BRA loc_0985A5
}

code_0985E6 {
    COP [set_tile_at] ( #00, #$F500 )
    COP [destroy_self]
    RTL 
}

code_0985EE {
    COP [show_dialog] ( &string_0985F3 )
    RTL 
}

string_0985F3 `[DEF][PAL:2][N] Locked from the inside.[PAL:0][END]`

string_09860D `[DEF] Listening at the door,[N] he heard voices.[FIN][PAL:3]It's a worthless plan.[N]Kidnapping factory workers[N]from Rococo.[FIN][PAL:2]There's a labor shortage![N]Our budget's been slashed![N]What do the Hackers think[N]of the invention!?[FIN][PAL:3]I never asked you to[N]invent anything. You[N]can just run this[N]Android laboratory.[FIN]And why would it take[N]such a long time just to[N]threaten the Elder?[FIN][PAL:2]...Hey![N]I have my own plan.[N]Don't worry about it![FIN][PAL:3]OK.[N][PAU:1E]Then let's see what[N]you can do.[N][PAU:1E]Dr.Einst, [FIN]I'll take the Mayor.[N]That's the key to[N]my whole plan.[FIN]...but doesn't it seem[N]like that guy has been[N]listening to everything[N]we say?[FIN][PAL:2]What!?[N][PAU:3C]Hey...[N]What are you doing!![PAL:0][END]`

string_098813 `[DEF]Idiot!![N]100 years of [N][PAL:2]toilet cleaning[PAL:0] for you!![N]Get out of here!![END]`