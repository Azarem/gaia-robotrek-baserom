---------------------------------------------

actor_0A8A38 [
  actor < #00, #00, #69, #80, #00, {

  code_0A8A3D:
    COP [set_interact] ( &code_0A8A46 )
    COP [solid_on]
    COP [mark_resume]
    RTL 
} >
]

code_0A8A46 {
    COP [branch_if_map] ( #$0132, &code_0A8A56 )
    COP [switch_counter] ( #01, #03, &code_0A8A5B, &code_0A8A6B, &code_0A8A7D )
}

code_0A8A56 {
    COP [show_dialog] ( &string_0A8BF3 )
    RTL 
}

code_0A8A5B {
    COP [branch_if_flag] ( #$81BE, &code_0A8A66 )
    COP [show_dialog] ( &string_0A8A99 )
    RTL 
}

code_0A8A66 {
    COP [show_dialog] ( &string_0A8AB9 )
    RTL 
}

code_0A8A6B {
    COP [branch_if_counter] ( #82, #$9000, &code_0A8A94 )
    COP [branch_if_flag] ( #$835C, &code_0A8A8F )
    COP [show_dialog] ( &string_0A8AD8 )
    RTL 
}

code_0A8A7D {
    COP [branch_if_counter] ( #82, #$9000, &code_0A8A94 )
    COP [branch_if_flag] ( #$835C, &code_0A8A8F )
    COP [show_dialog] ( &string_0A8B30 )
    RTL 
}

code_0A8A8F {
    COP [show_dialog] ( &string_0A8B7A )
    RTL 
}

code_0A8A94 {
    COP [show_dialog] ( &string_0A8BCA )
    RTL 
}

string_0A8A99 `[DEF][PAL:2] Tool Shop.[N][PAL:0] Opening soon![END]`

string_0A8AB9 `[DEF][PAL:2] Tool Shop.[N][PAL:0] Open today!![END]`

string_0A8AD8 `[DEF][PAL:2] Mayor's House Fund Drive![N][PAL:0] Your loyalty will[N] build a new town.[N][PAU:1E]        Building Committee[END]`

string_0A8B30 `[DEF][PAL:2] Mayor's House Fund Drive![N][PAL:0][N] Details at Building Site[N] To Building Committee[END]`

string_0A8B7A `[DEF] Mayor's House is finished.[N][::] Fund drive over.[N] Thanks for your help.[PAU:1E]        Building Committee[END]`

string_0A8BCA `[DEF][PAL:2] Mayor's Building Fund[N] Goal Achieved![FIN][PAL:0][JMP:&string_0A8B7A+M]`

string_0A8BF3 `[DEF] An unknown [PAL:2]theft ring[PAL:0][N] has been active here.[N][PAU:1E] Lock your doors[N] when you go out.[END]`