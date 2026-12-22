---------------------------------------------

actor_05808D [
  actor < #00, #00, #69, #00, #01, {

  code_058092:
    COP [set_interact] ( &code_058109 )
    COP [branch_if_flags] ( #$1033, #$0183, &code_0580A1 )
    COP [mark_resume]
    RTL 
} >
]

code_0580A1 {
    COP [branch_if_flag] ( #$8182, &code_0580B7 )
    COP [gosub] ( &code_0580F4 )
    COP [show_dialog] ( &string_0581C1 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8182 )
}

code_0580B7 {
    COP [solid_on_at] ( #01, #07 )
    COP [solid_on_at] ( #00, #07 )
    COP [solid_on_at] ( #FF, #07 )
    COP [solid_on_at] ( #FE, #07 )
    COP [solid_on_at] ( #FD, #07 )
    COP [solid_on_at] ( #FC, #07 )
    COP [solid_on_at] ( #FB, #07 )
}

code_0580D3 {
    COP [yield]
    COP [branch_if_in_rect] ( #7F, #$2B14, #$2B1A, &code_0580E0 )
    BRA code_0580D3
}

code_0580E0 {
    COP [branch_if_pad_clear] ( #$0400, &code_0580D3 )
    COP [gosub] ( &code_0580F4 )
    COP [show_dialog] ( &string_0581C1 )
    COP [unmask_input] ( #$FF50 )
    BRA code_0580D3
}

code_0580F4 {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8000 )
    COP [delay_frames] ( #$001E )
    COP [queue_sfx_3] ( #28 )
    COP [delay_frames] ( #$0030 )
    COP [return]
}

code_058109 {
    COP [branch_if_map] ( #$0139, &code_058114 )
    COP [show_dialog] ( &string_058119 )
    RTL 
}

code_058114 {
    COP [show_dialog] ( &string_058146 )
    RTL 
}

string_058119 `[DEF] [NAM:0] looks[N] in the mailbox.[N] Nothing is there.[END]`

string_058146 `[DEF] [NAM:0][N] looks in the mailbox.[N][PAU:A] A [PAL:3]Love Letter[PAL:0]![FIN][PAL:2] Polon, you are the[N] sunshine of my life.[N] I want to see you always.[N][SKP:F]Your Secret Admirer[END]`

string_0581C1 `[DEF][TPL:1][NAM:0], hear that?[N][PAU:14]Your father is on his[N]way here...[FIN]In any case, please[N]return to your[N]house at once.[END]`