?BANK 0C

?INCLUDE 'actor_0CDFF3'

---------------------------------------------

actor_0CE11C [
  actor < #00, #00, #69, #00, #01, {

  code_0CE121:
    COP [gate_flag] ( #$832E )
    COP [set_interact] ( &code_0CE15C )
    COP [mark_resume]
    COP [branch_if_flags] ( #$21A0, #$21A1, #$21A2, #$01A3, &code_0CE138 )
    RTL 
} >
]

code_0CE138 {
    COP [mask_input] ( #$FF50 )
    LDA #$00B4
    STA $30
    COP [camera_y_shake]
    COP [spawn_effect] ( #03, #03, #0C, #0C, #38 )
    LDA #$00B4
    STA $30
    COP [camera_y_shake]
    COP [set_flag] ( #$832E )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_0CE15C {
    COP [branch_if_flag] ( #$81A2, &code_0CE182 )
    COP [branch_if_focus_id] ( #59, &code_0CE168 )
    RTL 
}

code_0CE168 {
    COP [show_dialog] ( &string_0CE194 )
    COP [release_id] ( #59 )
    COP [set_flag] ( #$81A2 )
    COP [branch_if_flags] ( #$21A0, #$21A1, #$81A3, &code_0CE18F )
    COP [set_flag] ( #$81A3 )
    RTL 
}

code_0CE182 {
    COP [claim_id] ( #59, &actor_0CDFF3.code_0CE031 )
    COP [show_dialog] ( &string_0CE1B1 )
    COP [set_flag] ( #$01A2 )
}

code_0CE18F {
    COP [set_flag] ( #$01A3 )
    RTL 
}

string_0CE194 `[DEF] [NAM:0] set up[N] the [PAL:2]Blue Jar[PAL:0]![END]`

string_0CE1B1 `[DEF] [NAM:0] took back[N] the [PAL:2]Blue Jar[PAL:0]![END]`