---------------------------------------------

actor_0AC65A [
  actor < #00, #00, #49, #00, #00, {

  code_0AC65F:
    COP [gate_flag] ( #$80E6 )
    COP [set_flag] ( #$8000 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0AC6B5 )
    COP [set_flag] ( #$8001 )

  loc_0AC67C:
    COP [mark_resume]
    COP [branch_if_flag] ( #$8005, &code_0AC68B )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA loc_0AC67C
} >
]

code_0AC68B {
    COP [set_flag] ( #$80E6 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0006 )

  loc_0AC698:
    COP [walk_to_x] ( #07, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC698

  loc_0AC6A5:
    COP [walk_to_y] ( #04, #11, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AC6A5

  loc_0AC6B2:
    COP [destroy_self]
    RTL 
}

string_0AC6B5 `[DEF][TPL:A]Hey,[PAU:1E] Dr.Akihabara! The[N][PAU:1E][TPL:0] doesn't work. What's[N]wrong with it!?[FIN][TPL:2]It's obvious this isn't[N]just a normal stone.[FIN]It's not perfected yet.[N]It's still missing a part.[N][PAU:1E]It's missing a part?[N]Is there some technique...[FIN][TPL:A][DLY:9]He... [PAU:1E][DLY:0]He's useless![N]He doesn't understand.[N]I will let you see it.[FIN]My plan was to get the[N]jump on the home planet.[N]If I don't understand this[N]power it's all in vain.[FIN]Stop it.[N]I won't ask you again![N]Hey!! Is someone there?[END]`