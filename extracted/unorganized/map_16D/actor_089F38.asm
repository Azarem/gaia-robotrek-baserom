---------------------------------------------

actor_089F38 [
  actor < #00, #00, #49, #00, #00, {

  code_089F3D:
    COP [gate_flag] ( #$814C )
    COP [gate_flag] ( #$0139 )
    COP [branch_if_flag] ( #$8142, &code_08A07C )
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_08A1E0 )
    COP [delay_frames] ( #$003C )
    COP [set_anim_spd] ( #02, #3C )
    COP [wait_anim_frames]
    COP [set_anim_spd] ( #03, #3C )
    COP [wait_anim_frames]
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08A253 )

  loc_089F74:
    COP [walk_to_x] ( #07, #11, #14 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_089F74

  loc_089F81:
    COP [set_anim_spd] ( #02, #3C )
    COP [wait_anim_frames]
    COP [solid_off]
    STZ $30

  loc_089F8B:
    COP [walk_seeks] ( #02, #01, #04, #11 )
    COP [wait_anim_done]
    BRA loc_089F8B

  loc_089F95:
    COP [walk_to_x] ( #07, #11, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_089F95

  loc_089FA2:
    COP [walk_to_y] ( #04, #11, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_089FA2

  loc_089FAF:
    COP [walk_to_x] ( #07, #11, #12 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_089FAF

  loc_089FBC:
    COP [set_anim_spd] ( #03, #3C )
    COP [wait_anim_frames]
    COP [solid_off]
    STZ $30

  loc_089FC6:
    COP [walk_seeks] ( #03, #00, #04, #11 )
    COP [wait_anim_done]
    BRA loc_089FC6

  loc_089FD0:
    COP [walk_to_x] ( #07, #11, #14 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_089FD0

  loc_089FDD:
    COP [set_anim_spd] ( #03, #3C )
    COP [wait_anim_frames]
    COP [solid_off]
    STZ $30

  loc_089FE7:
    COP [walk_seeks] ( #03, #00, #04, #11 )
    COP [wait_anim_done]
    BRA loc_089FE7

  loc_089FF1:
    COP [walk_to_x] ( #07, #11, #16 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_089FF1

  loc_089FFE:
    COP [set_anim_spd] ( #03, #3C )
    COP [wait_anim_frames]
    COP [solid_off]
    STZ $30

  loc_08A008:
    COP [walk_seeks] ( #03, #00, #04, #11 )
    COP [wait_anim_done]
    BRA loc_08A008

  loc_08A012:
    COP [walk_to_x] ( #07, #11, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A012

  loc_08A01F:
    COP [walk_to_y] ( #04, #11, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A01F

  loc_08A02C:
    COP [walk_to_x] ( #07, #11, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A02C

  loc_08A039:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_08A2E0 )
    COP [choice_menu] ( #$0202, &code_list_08A08F )

  code_08A048:
    COP [solid_off]
    STZ $30

  loc_08A04C:
    COP [walk_seeks] ( #02, #01, #04, #11 )
    COP [wait_anim_done]
    BRA loc_08A04C

  loc_08A056:
    COP [walk_to_x] ( #07, #11, #15 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_08A056

  loc_08A063:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [unmask_input] ( #$FF50 )
    COP [show_dialog] ( &string_08A34E )
    COP [set_flag] ( #$8142 )
    COP [apply_flag_reset] ( #$037E )
    COP [set_flag] ( #$037E )
} >
]

code_08A07C {
    COP [set_interact] ( &code_08A09F )
    COP [solid_on]

  code_08A082:
    COP [mark_resume]
    COP [wait_facing] ( &code_08A082 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_08A082
}

code_list_08A08F [
  &code_08A095   ;00
  &code_08A095   ;01
  &code_08A095   ;02
]

code_08A095 {
    COP [show_dialog] ( &string_08A32F )
    COP [set_resume] ( @code_08A048 )
    RTL 
}

code_08A09F {
    COP [branch_if_flag] ( #$835E, &code_08A0B2 )
    COP [show_dialog] ( &string_08A0B7 )
    COP [add_gp] ( #$5000 )
    COP [set_flag] ( #$835E )
    RTL 
}

code_08A0B2 {
    COP [show_dialog] ( &string_08A1B6 )
    RTL 
}

string_08A0B7 `[DEF][TPL:15]What! [PAU:1E][NAM:0][N]picked a Red Straw![FIN]But you're supposed to[N]guide Cookie...[N][PAU:1E]Take care of her.[FIN]We can't bother you with[N]this. You must prepare.[N]The tool shop is in the[N]residential area.[FIN] [NAM:0] received [PAL:2]5000 GP[PAL:0]![FIN]The [PAL:2]Lab Warehouse[PAL:0][N]will have to be opened.[N]Feel free to take[N]whatever you need.[END]`

string_08A1B6 `[DEF][TPL:15]Please take care[N]of Tira. I'm[N]counting on you.[END]`

string_08A1E0 `[DEF][TPL:15]Tira and the Tetron[N]have fallen into the[N]hands of the Hackers.[FIN]Will someone volunteer to[N]go to the Fortress and[N]rescue Tira?[END]`

string_08A253 `[DEF]This is shameful! There's[N]no other way. Gather[N]around, we'll draw[N][PAL:2]Straws[PAL:0].[FIN][PAL:2]Red Straw [PAL:0]- that's it.[N]Whoever draws one will[N]join the rescue team.[N]OK?[END]`

string_08A2E0 `[DEF][TPL:15][NAM:0],[N]please take one.[FIN]There's only two left...[N]Which one do you want?[N] Right one.[N] Left one.`

string_08A32F `[CLR][N] [NAM:0] gets the[N][PAL:2] Red Straw[PAL:0]![END]`

string_08A34E `[DEF][TPL:15]Those of you with Red[N]Straws, get to the [PAL:2]Dock[PAL:0].[FIN]It's up to you whether[N]or not Choco is taken over[N]by the Hackers.[N][PAU:1E]I'm counting on you.[END]`