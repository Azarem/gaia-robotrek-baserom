?BANK 0C

---------------------------------------------

actor_0CDFF3 [
  actor < #00, #00, #69, #00, #01, {

  code_0CDFF8:
    COP [set_interact] ( &code_0CE003 )
    COP [mark_resume]
    COP [gate_flag] ( #$832E )
    RTL 
} >
]

code_0CE003 {
    COP [branch_if_flag] ( #$81A0, &code_0CE01F )
    COP [branch_if_focus_id] ( #58, &code_0CE00F )
    RTL 
}

code_0CE00F {
    COP [show_dialog] ( &string_0CE036 )
    COP [release_id] ( #58 )
    COP [set_flag] ( #$01A3 )
    COP [set_flag] ( #$81A0 )
    RTL 
}

code_0CE01F {
    COP [claim_id] ( #58, &code_0CE031 )
    COP [show_dialog] ( &string_0CE052 )
    COP [set_flag] ( #$01A0 )
    COP [set_flag] ( #$01A3 )
    RTL 
}

code_0CE031 {
    COP [show_dialog] ( &string_0CE071 )
    RTL 
}

string_0CE036 `[DEF] [NAM:0] set up[N] the [PAL:2]Red Jar[PAL:0]![END]`

string_0CE052 `[DEF] [NAM:0] took back[N] the [PAL:2]Red Jar[PAL:0]![END]`

string_0CE071 `[DEF] Items are full, you[N] can't take it back...[END]`