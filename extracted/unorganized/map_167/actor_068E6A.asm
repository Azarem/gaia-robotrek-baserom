---------------------------------------------

actor_068E6A [
  actor < #00, #00, #49, #00, #00, {

  code_068E6F:
    COP [gate_flag_expr] ( #$112A, #$8130 )
    COP [mark_resume]
    COP [branch_if_y_facing] ( #0D, #FF, &code_068E7E )
    RTL 
} >
]

code_068E7E {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_068EA3 )
    COP [delay_frames] ( #$001E )
    COP [camera_scroll] ( #00, #00, #FB, #01 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_068EAD )
    COP [set_flag] ( #$8001 )

  loc_068E9C:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_068E9C
}

string_068EA3 `[DEF]Uhmmm...[END]`

string_068EAD `[DF2]Uhmmm...[N][PAU:3C]Are you [PAU:1E]from this planet?[N][PAU:3C]Hello,[PAU:1E] I'm [PAU:1E][PAL:3]Tira[PAL:0].[FIN]Is this a[PAU:1E] Cave planet?[N][PAU:3C]It's not too warm.[N][PAU:1E]It's just fine.[N][PAU:1E]I really like it.[END]`