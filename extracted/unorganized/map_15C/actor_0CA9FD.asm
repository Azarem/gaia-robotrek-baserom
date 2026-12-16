---------------------------------------------

actor_0CA9FD [
  actor < #00, #00, #49, #00, #02, {

  code_0CAA02:
    COP [set_flag] ( #$8321 )
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0078 )
    COP [set_anim] ( #20 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CAA6C )
    COP [set_flag] ( #$8001 )

  loc_0CAA24:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8002, &code_0CAA33 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0CAA24
} >
]

code_0CAA33 {
    COP [set_anim_spd] ( #0D, #10 )
    COP [wait_anim_frames]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CAAAE )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CAAEE )
    COP [request_map] ( #$013A, #04, #01, #07, #1B )
    LDA #$0002
    STA $0608
    LDA #$0070
    STA $060A
    LDA #$0070
    STA $060C
    COP [set_flag] ( #$0321 )
    COP [mark_resume]
    RTL 
}

string_0CAA6C `[DEF][PAL:3]I...[N]I have a question.[N][PAL:2]Bucky[PAL:3]what's that?[N]A buck-toothed guy?[NXT]`

string_0CAAAE `[DEF][PAL:3]Oh, really?[N][PAU:1E]I learned a lot.[N]Bucky is lucky to[N]leave his name.[NXT]`

string_0CAAEE `[DEF][PAL:3]Good, everyone.[N]Do you understand [PAL:2][PAU:1E]Debug?[N][PAL:3][PAU:28]We've finished studying.[N]Back to the story.[END]`