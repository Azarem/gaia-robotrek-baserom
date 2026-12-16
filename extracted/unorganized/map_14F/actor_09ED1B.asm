---------------------------------------------

actor_09ED1B [
  actor < #00, #00, #49, #00, #00, {

  loc_09ED20:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8002, &code_09ED2F )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_09ED20
} >
]

code_09ED2F {
    COP [walk_to_y] ( #04, #01, #05 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_09ED2F

  loc_09ED3C:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_09ED6F )
    COP [set_flag] ( #$8003 )
    COP [show_dialog] ( &string_09EE7A )
    COP [set_flag] ( #$8005 )
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_09EECB )
    COP [solid_off]

  loc_09ED5B:
    COP [walk_to_y] ( #04, #01, #10 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_09ED5B

  loc_09ED68:
    COP [set_flag] ( #$8004 )
    COP [destroy_self]
    RTL 
}

string_09ED6F `[DEF][TPL:C]What are you thinking!?[N][TPL:0] was one[N]of Rask's inventions...[FIN]I... I know.[FIN][PAU:1E]Rask deeply regrets[N]having made this...[N][PAU:14]You shouldn't know about[N]the passage of time.[FIN]So he left Choco, looking[N]for a place where he[N]could bury it...[FIN][TPL:D]Hmmm...[N][PAU:1E]After all you're only a[N][TPL:1A], Napoleon.[FIN]You will never be able to[N]understand people's minds.[NXT]`

string_09EE7A `[DEF]Rose? After I finish this[N]guy off you can continue[N]testing the machine.[N][PAU:1E]I will take the [TPL:0].[END]`

string_09EECB `[DEF][TPL:C]...Gateau![END]`