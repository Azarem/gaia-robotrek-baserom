?BANK 0C

?INCLUDE 'actor_0CDFF3'

---------------------------------------------

actor_0CE095 [
  actor < #00, #00, #69, #00, #01, {

  code_0CE09A:
    COP [set_interact] ( &code_0CE0A5 )
    COP [mark_resume]
    COP [gate_flag] ( #$832E )
    RTL 
} >
]

code_0CE0A5 {
    COP [branch_if_flag] ( #$81A1, &code_0CE0C9 )
    COP [branch_if_focus_id] ( #5A, &code_0CE0B1 )
    RTL 
}

code_0CE0B1 {
    COP [show_dialog] ( &string_0CE0DB )
    COP [release_id] ( #5A )
    COP [set_flag] ( #$81A1 )
    COP [branch_if_flags] ( #$41A2, #$01A3, &code_0CE0D6 )
    COP [set_flag] ( #$81A3 )
    RTL 
}

code_0CE0C9 {
    COP [claim_id] ( #5A, &actor_0CDFF3.code_0CE031 )
    COP [show_dialog] ( &string_0CE0FA )
    COP [set_flag] ( #$01A1 )
}

code_0CE0D6 {
    COP [set_flag] ( #$01A3 )
    RTL 
}

string_0CE0DB `[DEF] [NAM:0] set up[N] the [PAL:2]Yellow Jar[PAL:0]![END]`

string_0CE0FA `[DEF] [NAM:0] took back[N] the [PAL:2]Yellow Jar[PAL:0]![END]`