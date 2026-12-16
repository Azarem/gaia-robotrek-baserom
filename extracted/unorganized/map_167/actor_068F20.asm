---------------------------------------------

actor_068F20 [
  actor < #00, #00, #49, #00, #00, {

  code_068F25:
    COP [gate_flag_expr] ( #$112A, #$8130 )
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_068F34 )
    RTL 
} >
]

code_068F34 {
    COP [walk_to_y] ( #08, #01, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_068F34

  loc_068F41:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_068F7B )
    COP [branch_if_companions] ( #$0000, &code_068F56 )
    COP [show_dialog] ( &string_068FF7 )
    BRA loc_068F5A
}

code_068F56 {
    COP [show_dialog] ( &string_068FCC )

  loc_068F5A:
    COP [set_flag] ( #$8130 )
    LDA #$0001
    STA $0608
    LDA #$0070
    STA $060A
    LDA #$0070
    STA $060C
    COP [request_map] ( #$0166, #04, #01, #08, #2B )
    COP [mark_resume]
    RTL 
}

string_068F7B `[DF2][DLY:2]Princess! [PAU:1E]I told[N]you not to go out![N][PAU:1E]Back to the ship...[N][DLY:9]...[DLY:2][PAU:3C]Oh! [PAU:3C]What's this!![NXT]`

string_068FCC `[DF2]Are you [NAM:0]?[N][PAU:3C]What a coincidence![N]I'm her Consul![FIN][JMP:&string_06902D]`

string_068FF7 `[DF2]You're [NAM:0] aren't you?[N][PAU:1E]I recognize you.[N][PAU:3C]I'm her Consul![FIN][JMP:&string_06902D]`

string_06902D `...[PAU:3C]People can see us here.[N]Let's go somewhere[N]and I'll fill you in.[DLY:0][END]`