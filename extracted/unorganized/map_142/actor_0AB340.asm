?BANK 0A

?INCLUDE 'actor_0A8010'

---------------------------------------------

actor_0AB340 [
  actor < #00, #00, #49, #00, #00, {

  code_0AB345:
    COP [set_interact] ( &code_0AB35D )
    COP [solid_on]

  code_0AB34B:
    COP [wait_facing] ( &code_0AB34B )
    COP [wander_rect] ( #17, #1B, #00, #07 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0AB34B
} >
]

code_0AB35D {
    COP [branch_if_companions] ( #$0002, &actor_0A8010.code_0A8126 )
    COP [branch_if_flag] ( #$8189, &code_0AB391 )
    COP [branch_if_flag] ( #$8188, &code_0AB38C )
    COP [branch_if_flags] ( #$1104, #$0105, &code_0AB382 )
    COP [branch_if_flag] ( #$8105, &code_0AB387 )
    COP [show_dialog] ( &string_0AB396 )
    RTL 
}

code_0AB382 {
    COP [show_dialog] ( &string_0AB3E1 )
    RTL 
}

code_0AB387 {
    COP [show_dialog] ( &string_0AB41A )
    RTL 
}

code_0AB38C {
    COP [show_dialog] ( &string_0AB45B )
    RTL 
}

code_0AB391 {
    COP [show_dialog] ( &string_0AB48E )
    RTL 
}

string_0AB396 `[DEF]Hello![N][PAU:1E]After I moved in, I [N]finally got my own room.[N][PAU:1E]I'm happy. Can't you tell?[END]`

string_0AB3E1 `[DEF]My mother is out. She [N]said our neighbor would[N]show her a big jewel.[END]`

string_0AB41A `[DEF]My mother is[N]not a thief![N][PAU:1E]She always says she hates[N]liars and thieves![END]`

string_0AB45B `[DEF]Right? My mother is not[N]a thief!?[N]I believe my mother![END]`

string_0AB48E `[DEF]What? The girl next door[N]wants to be my friend?[N][PAU:14]...[PAU:14]I'm bashful.[END]`