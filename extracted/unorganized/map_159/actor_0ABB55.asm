---------------------------------------------

actor_0ABB55 [
  actor < #00, #00, #49, #00, #00, {

  code_0ABB5A:
    COP [gate_flag] ( #$810F )
    COP [branch_if_flags] ( #$1108, #$010F, &code_0ABB79 )
    COP [set_interact] ( &code_0ABBBB )
    COP [solid_on]

  code_0ABB6C:
    COP [mark_resume]
    COP [wait_facing] ( &code_0ABB6C )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0ABB6C
} >
]

code_0ABB79 {
    COP [set_flag] ( #$8000 )
    COP [companion_sprite_reset]
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0ABC74 )
    COP [set_flag] ( #$8001 )
    COP [set_flag] ( #$810F )

  loc_0ABB98:
    COP [walk_to_x] ( #07, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ABB98

  loc_0ABBA5:
    COP [walk_to_y] ( #04, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ABBA5

  loc_0ABBB2:
    COP [solid_off]
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_0ABBBB {
    COP [branch_if_companions] ( #$0002, &code_0ABBC6 )
    COP [show_dialog] ( &string_0ABBCB )
    RTL 
}

code_0ABBC6 {
    COP [show_dialog] ( &string_0ABD73 )
    RTL 
}

string_0ABBCB `[DEF][TPL:14]It's a good time to come[N]here. Look at this![FIN]There's nothing here,[N]but it's still strange...[N][PAU:1E]If you walk like this, [N][PAL:2]something[PAL:0] is here![FIN]A big place like this[N]would be a good place to[N]build, but....[N][PAU:1E]I have to give up.[END]`

string_0ABC74 `[DEF][TPL:14]...Igor, did you see that![N]That boy![FIN][TPL:13]Yes, I saw him! He went[N]in where there was[N]nothing, then appeared![FIN][TPL:14]A mysterious boy. I want[N]him to come and play when[N]the house is done.[FIN]Well,[PAU:1E] we have to look[N]for another place.[FIN]I'll build somewhere in[N]this forest. I hope that[N]he will come to visit.[N][PAU:1E]Well, Igor. Let's go.[END]`

string_0ABD73 `[DEF]Hmmm... Such a[N]friendly mouse.[END]`