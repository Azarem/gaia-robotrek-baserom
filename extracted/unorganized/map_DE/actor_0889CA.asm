---------------------------------------------

actor_0889CA [
  actor < #01, #00, #49, #00, #00, {

  code_0889CF:
    COP [gate_flag_expr] ( #$10D0, #$80D1 )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [solid_on]
    COP [set_interact] ( &code_088A04 )
    COP [delay_frames] ( #$0050 )
    COP [show_dialog] ( &string_088A61 )
    COP [set_flag] ( #$80D1 )
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$81F6 )

  code_0889F7:
    COP [mark_resume]
    COP [wait_facing] ( &code_0889F7 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0889F7
} >
]

code_088A04 {
    COP [branch_if_companions] ( #$0002, &code_088A0F )
    COP [show_dialog] ( &string_088A14 )
    RTL 
}

code_088A0F {
    COP [show_dialog] ( &string_088A44 )
    RTL 
}

string_088A14 `[DEF][TPL:4][PAL:2]The Roof[PAL:0] is [N][PAL:2]←[PAL:0] from here...[N][PAU:1E]What's happened?[END]`

string_088A44 `[DEF][TPL:4]Another mouse!?[N]What a bother![END]`

string_088A61 `[DFT][TPL:4][NAM:0], [PAU:3C]I want to[N]take your picture for the[N]article on the fake Mayor.[FIN]This is not the time.[N][PAU:1E]What? Looking for Rose?[N]She's on [PAL:2]The Roof[PAL:0], I[N]think...[PAU:3C] What's happened?[END]`