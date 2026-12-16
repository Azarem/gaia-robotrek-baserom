---------------------------------------------

actor_09D757 [
  actor < #00, #00, #49, #00, #00, {

  code_09D75C:
    COP [gate_flag] ( #$80FF )

  loc_09D760:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8001, &code_09D76F )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_09D760
} >
]

code_09D76F {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$0078 )

  loc_09D777:
    COP [walk_to_y] ( #08, #01, #1C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09D777

  loc_09D784:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09D7B2 )
    COP [delay_frames] ( #$001E )
    COP [set_flag] ( #$80FF )
    COP [request_map] ( #$013A, #04, #01, #07, #1B )
    LDA #$0002
    STA $0608
    LDA #$0070
    STA $060A
    LDA #$0070
    STA $060C
    COP [mark_resume]
    RTL 
}

string_09D7B2 `[DEF][PAL:3]Woman:[N][PAL:0]Are you better now?[N]You were so sick.[N]You won't need this...[FIN]Uhmmm... [PAU:1E]I'm sorry.[N][PAU:1E]You were asleep, and[N]didn't know.[N][PAU:1E]I'm [PAL:3]Polon[PAL:0].[FIN]You fell by the river.[N]I found you, and[N]took you to my house.[N][PAU:1E]You were badly injured...[FIN]Let's go to my house.[N]You should try to[N]take it easy...[PAU:3C]OK?[END]`