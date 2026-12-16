?BANK 0A

?INCLUDE 'actor_0AD7CD'

---------------------------------------------

actor_0AC14B [
  actor < #00, #00, #49, #00, #00, {

  code_0AC150:
    COP [gate_flag] ( #$80E5 )
    COP [branch_if_flag] ( #$80F0, &code_0AC15F )
    COP [teleport_xy_facing] ( #17, #04, #00 )
} >
]

code_0AC15F {
    COP [set_interact] ( &code_0AC1A2 )
    COP [solid_on]

  code_0AC165:
    COP [branch_if_at_xy_facing] ( #18, #03, #FF, &code_0AC172 )
    COP [branch_if_flag] ( #$8002, &code_0AC17D )
}

code_0AC172 {
    COP [wait_facing] ( &code_0AC165 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_0AC165
}

code_0AC17D {
    COP [mask_input] ( #$FFF0 )

  loc_0AC181:
    COP [walk_to_x] ( #0B, #01, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC181

  loc_0AC18E:
    COP [set_flag] ( #$80F0 )
    COP [set_flag] ( #$0002 )
    COP [delay_frames] ( #$0010 )
    COP [unmask_input] ( #$FFF0 )
    COP [solid_on]
    BRA code_0AC165
}

code_0AC1A2 {
    COP [branch_if_companions] ( #$0002, &actor_0AD7CD.code_0AD806 )
    COP [branch_if_flag] ( #$80F0, &code_0AC1B8 )
    COP [branch_if_focus_id] ( #5E, &code_0AC1BD )
    COP [show_dialog] ( &string_0AC1C6 )
    RTL 
}

code_0AC1B8 {
    COP [show_dialog] ( &string_0AC205 )
    RTL 
}

code_0AC1BD {
    COP [show_dialog] ( &string_0AC23C )
    COP [set_flag] ( #$8002 )
    RTL 
}

string_0AC1C6 `[DEF]Hey, you. There's[N]a [PAL:2]Meeting[PAL:0] going on.[N]Suspicious lads like you[N]can't pass.[END]`

string_0AC205 `[DEF]The morning meeting[N]will start soon.[N]Blackmore has some[N]important news.[END]`

string_0AC23C `[DEF]You... [PAU:1E]You were in the [N]Leaders class.[N]I'm so sorry![N]Go on in![END]`