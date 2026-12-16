?BANK 09

?INCLUDE 'actor_09F2DE'

---------------------------------------------

actor_09EF25 [
  actor < #00, #00, #49, #00, #00, {

  code_09EF2A:
    COP [mask_input] ( #$FF50 )
    COP [set_sprite_priority] ( #30 )
    COP [set_flag] ( #$8321 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_09EF77 )
    COP [set_flag] ( #$8001 )
    COP [show_dialog] ( &string_09EFEA )

  loc_09EF4A:
    COP [walk_to_y] ( #04, #11, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09EF4A

  loc_09EF57:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09F01F )
    COP [delay_frames] ( #$001E )
    COP [gosub] ( &actor_09F2DE.code_09F46A )
    COP [request_map] ( #$015E, #08, #01, #07, #0C )
    COP [set_flag] ( #$0323 )
    COP [mark_resume]
    RTL 
} >
]

string_09EF77 `[DF2][TPL:B]Oh, Mayor. I have[N]a favor to ask...[FIN][TPL:9]Yes? What is it? Money??[N]Anything, just ask.[FIN][TPL:B]Really?[N][PAU:1E][NAM:0] has 3 stones.[N]I want them.[NXT]`

string_09EFEA `[DF2][TPL:9]They belong to someone?[N][PAU:1E]Nothing else?[N]I'll buy new ones.[NXT]`

string_09F01F `[DF2][TPL:B]No, only those will do![N][PAU:28]Right.[PAU:1E] I need them [PAU:1E]badly.[END]`