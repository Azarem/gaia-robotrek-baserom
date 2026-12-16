---------------------------------------------

actor_0AA6A7 [
  actor < #00, #00, #49, #00, #00, {

  code_0AA6AC:
    COP [gate_flag] ( #$8122 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0AA704 )
    COP [queue_sfx_2] ( #28 )
    COP [delay_frames] ( #$003C )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AA7D9 )
    COP [set_anim_spd] ( #02, #40 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_0AA804 )

  loc_0AA6DB:
    COP [walk_to_x] ( #07, #01, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AA6DB

  loc_0AA6E8:
    COP [walk_to_y] ( #04, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AA6E8

  loc_0AA6F5:
    COP [set_flag] ( #$8122 )
    COP [set_flag] ( #$81F7 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
} >
]

string_0AA704 `[DEF][TPL:12]Wait![N]Not going back to Choco?[N]Explain, Rask.[FIN][TPL:11]I'm not going back.[N]I have something I have[N]to do on this planet.[FIN][TPL:12]You're a Choco scientist.[N][PAU:14]The [TPL:0] has[N]shown you, right?[FIN]Choco will be invaded[N]in the future...[N][PAU:28]How can you tell the King[N]to prepare for it now!?[NXT]`

string_0AA7D9 `[DEF][TPL:12]It's Cookie.[N][PAU:28]... What?[N][PAU:3C]OK.[PAU:1E] I'm coming.[NXT]`

string_0AA804 `[DEF][TPL:12]That was Napoleon.[N][PAU:1E]Something's happened, I [N]must return to the ship.[FIN]OK?[PAU:1E] I'm going. You must [N]change your mind by then![END]`