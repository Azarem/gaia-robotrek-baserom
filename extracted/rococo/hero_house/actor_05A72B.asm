?BANK 05

?INCLUDE 'actor_05955F'

---------------------------------------------

actor_05A72B [
  actor < #01, #00, #49, #00, #00, {

  code_05A730:
    COP [gate_flag_expr] ( #$10BC, #$80C0 )
    COP [solid_on]
    COP [set_interact] ( &code_05A780 )

  code_05A73C:
    COP [wait_facing] ( &code_05A73C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_companions] ( #$0001, &code_05A73C )
    COP [branch_if_companions] ( #$0002, &code_05A73C )
    COP [branch_if_in_rect] ( #7F, #$3902, #$3C09, &code_05A75C )
    BRA code_05A73C
} >
]

code_05A75C {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_05A7B3 )
}

code_05A771 {
    COP [set_flag] ( #$80C0 )
    COP [request_map] ( #$0013, #04, #00, #08, #06 )
    COP [mark_resume]
    RTL 
}

code_05A780 {
    COP [branch_if_companions] ( #$0002, &actor_05955F.code_0596D9 )
    COP [show_dialog] ( &string_05A794 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_05A771 )
    RTL 
}

string_05A794 `[DEF][PAL:2]Policeman:[N][NAM:0]![FIN][PAL:0]You're back![FIN][JMP:&string_05A7B3+M]`

string_05A7B3 `[DF5][PAL:3]Nagisa:[N][PAL:0]Ah, good.[N][NAM:0], listen...[FIN][PAL:2]Policeman:[N][::][PAL:0]What are you going to do![N][NAM:0]![FIN]No matter what, blood[N]is thicker than water![FIN]There were [PAL:2]3 Jewels [PAL:0]stolen,[N]and the Mayor says[N]you did it! You're[N]under arrest![END]`