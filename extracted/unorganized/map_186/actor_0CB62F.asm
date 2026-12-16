---------------------------------------------

actor_0CB62F [
  actor < #02, #00, #49, #00, #00, {

  code_0CB634:
    COP [gate_flag] ( #$8147 )
    COP [solid_on_at] ( #FD, #FA )
    COP [mark_resume]
    COP [branch_if_at_xy_facing] ( #0B, #23, #01, &code_0CB646 )
    RTL 
} >
]

code_0CB646 {
    COP [mask_input] ( #$FF50 )
    COP [show_dialog] ( &string_0CB6A1 )

  loc_0CB64E:
    COP [walk_to_x] ( #0B, #01, #0B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB64E

  loc_0CB65B:
    COP [walk_to_y] ( #08, #01, #25 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB65B

  loc_0CB668:
    COP [start_screen_effect] ( #00, #00, #01 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0CB6C7 )
    COP [unmask_input] ( #$FF50 )
    COP [solid_off_at] ( #00, #FE )

  loc_0CB67E:
    COP [walk_to_y] ( #08, #01, #29 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB67E

  loc_0CB68B:
    COP [walk_to_x] ( #0B, #01, #0E )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0CB68B

  loc_0CB698:
    COP [set_flag] ( #$8147 )
    COP [solid_off]
    COP [destroy_self]
    RTL 
}

string_0CB6A1 `[DEF][N]I found the intruder![N][PAU:1E]Stay put! Don't move![END]`

string_0CB6C7 `[DEF]To the Ruler![N][PAU:3C]...How about that.[N][PAU:1E]Don't you know me!?[N]It's me, [PAU:1E][PAL:2]Kotetsu[PAL:0].[FIN]Did you find[N][PAL:3]Mint[PAL:0]?[N][PAU:1E]She's [PAU:14]on board this ship![FIN]If she hangs around[N]my business will drop off![N]If you see her tell her[N]to go back to the ship![FIN][PAU:14]The Princess is in[N]the [PAL:2]next-floor Prison[PAL:0].[N]You saw the [PAL:2]red door[PAL:0]?[FIN][PAL:2]There are red,[N]yellow, and blue doors.[N]Each has a Password.[FIN][PAL:0]I know the red Password.[N][PAU:1E]I'll tell you.[FIN][N] [NAM:0] learned the[N][PAL:2] Red Password[PAL:0].[FIN]Well, do your best![N][PAU:1E]I have to find her![N][PAU:28]What a bother![END]`