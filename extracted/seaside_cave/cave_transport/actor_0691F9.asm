---------------------------------------------

actor_0691F9 [
  actor < #00, #00, #49, #00, #00, {

  code_0691FE:
    COP [branch_if_flags] ( #$1030, #$0031, &code_06922B )
    COP [gate_flag] ( #$8031 )
    COP [solid_on]
    COP [set_interact] ( &code_0692F8 )

  code_069210:
    COP [branch_if_flag] ( #$8004, &code_0692B4 )
    COP [wait_facing_anim] ( #08, &code_069210 )
    COP [wander_rect_anim] ( #0C, #08, #0E, #0F, #24, #23 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_069210
} >
]

code_06922B {
    COP [solid_on]
    COP [set_interact] ( &code_06938B )
    COP [solid_on_at] ( #FA, #02 )

  code_069235:
    COP [wait_facing_anim] ( #08, &code_069235 )
    COP [set_anim] ( #08 )
    COP [wait_anim_done]
    COP [branch_if_at_xy_facing] ( #09, #2A, #01, &code_069248 )
    BRA code_069235
}

code_069248 {
    COP [branch_if_pad_clear] ( #$0800, &code_069235 )
    COP [show_dialog] ( &string_0693A6 )
    BRA code_069235

  code_069254:
    COP [solid_off_at] ( #FA, #02 )
    COP [solid_off]
    COP [set_flag] ( #$8031 )
    COP [solid_off]
    STZ $30

  loc_069262:
    COP [walk_seeks] ( #00, #02, #04, #01 )
    COP [wait_anim_done]
    BRA loc_069262

  loc_06926C:
    COP [walk_to_y] ( #04, #01, #2B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06926C

  loc_069279:
    COP [walk_to_x] ( #07, #01, #09 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_069279

  loc_069286:
    COP [walk_to_y] ( #04, #01, #27 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_069286

  loc_069293:
    COP [unmask_input] ( #$FFF0 )

  loc_069297:
    COP [walk_to_x] ( #07, #01, #04 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_069297

  loc_0692A4:
    COP [walk_to_y] ( #04, #01, #30 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0692A4

  loc_0692B1:
    COP [destroy_self]
    RTL 
}

code_0692B4 {
    COP [solid_off]
    COP [mask_input] ( #$FF50 )
    COP [solid_off]
    STZ $30

  loc_0692BE:
    COP [walk_seeks] ( #00, #02, #0C, #11 )
    COP [wait_anim_done]
    BRA loc_0692BE

  loc_0692C8:
    COP [walk_to_y] ( #0C, #11, #2B )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0692C8

  loc_0692D5:
    COP [walk_to_x] ( #0F, #11, #0C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0692D5

  loc_0692E2:
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$8005 )
    COP [solid_on]

  code_0692EC:
    COP [wait_facing_anim] ( #08, &code_0692EC )
    COP [set_anim] ( #0A )
    COP [wait_anim_done]
    BRA code_0692EC
}

code_0692F8 {
    COP [branch_if_flag] ( #$8030, &code_06938B )
    COP [branch_if_flag] ( #$8004, &code_06937D )
    COP [branch_if_flag] ( #$8044, &code_069382 )
    COP [branch_if_flag] ( #$8003, &code_06936C )
    COP [branch_if_flag] ( #$8002, &code_069356 )
    COP [show_dialog] ( &string_0695BD )
    COP [show_dialog] ( &string_069667 )
    COP [choice_menu] ( #$0202, &code_list_069325 )
    RTL 
}

code_list_069325 [
  &code_06932B   ;00
  &code_069334   ;01
  &code_06932B   ;02
]

code_06932B {
    COP [show_dialog] ( &string_0696FD )
    COP [set_flag] ( #$8002 )
    RTL 
}

code_069334 {
    COP [show_dialog] ( &string_069695 )
    COP [set_flag] ( #$8003 )
    COP [choice_menu] ( #$0202, &code_list_069343 )
    RTL 
}

code_list_069343 [
  &code_06932B   ;00
  &code_069349   ;01
  &code_06932B   ;02
]

code_069349 {
    COP [show_dialog] ( &string_069790 )
    COP [set_flag] ( #$8004 )
    COP [set_flag] ( #$8044 )
    RTL 
}

code_069356 {
    COP [show_dialog] ( &string_069730 )
    COP [choice_menu] ( #$0202, &code_list_069361 )
    RTL 
}

code_list_069361 [
  &code_069367   ;00
  &code_069334   ;01
  &code_069367   ;02
]

code_069367 {
    COP [show_dialog] ( &string_06976C )
    RTL 
}

code_06936C {
    COP [show_dialog] ( &string_069730 )
    COP [choice_menu] ( #$0202, &code_list_069377 )
    RTL 
}

code_list_069377 [
  &code_069367   ;00
  &code_069349   ;01
  &code_069367   ;02
]

code_06937D {
    COP [show_dialog] ( &string_069845 )
    RTL 
}

code_069382 {
    COP [show_dialog] ( &string_0693CA )
    COP [set_flag] ( #$8004 )
    RTL 
}

code_06938B {
    COP [branch_if_focus_id] ( #4F, &code_069395 )
    COP [show_dialog] ( &string_069427 )
    RTL 
}

code_069395 {
    COP [show_dialog] ( &string_069497 )
    COP [release_id] ( #4F )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_069254 )
    RTL 
}

string_0693A6 `[DEF]Hey, are you[N]escaping alone?[N]That's not right![END]`

string_0693CA `[DEF]What ......[N]Why have you come back?[FIN]Oh well...[N]This time do it right![N][DLY:9]...[DLY:1]Ready?[N][PAU:3C]One...[PAU:3C]Two...[PAU:3C]Three![DLY:0][END]`

string_069427 `[DEF]It's you![N]What?? You got a [PAL:2]Key[PAL:0]?[N]Where is it?[FIN][PAL:2]Equip it and show me[PAL:0].[N]It's a rule to equip and[N]show what you're[N]giving to someone.[END]`

string_069497 `[DEF]I was waiting![N]What? Is that a Key? I'll[N]borrow it for a while![FIN] [NAM:0] has lost the[N][PAL:2] Key[PAL:0]![FIN]Heh heh heh.[N]I'm finally free.[N]Thank you.[FIN]What? A guard?[N][PAL:2]The children[PAL:0]?[N]They went somewhere.[FIN]I didn't catch[N]your name.[N]... What? [PAU:3C][NAM:0]!?[N][PAU:3C]... Is that right? [PAU:1E]You...[FIN]Never mind...[PAU:3C]I'm going.[N][PAU:1E]I am [PAL:2][DLY:9]Kotetsu[PAL:0][DLY:0].[N][PAU:3C]I'm sure we'll[N]meet again. Remember me.[END]`

string_0695BD `[DEF]Oh, no. They caught you,[N]too? You're very brave[N]to come to this[N]kind of place alone.[FIN]I never suspected[N]that suspicious guys[N]like these were[N]in the cave.[FIN]All I did was say hello,[N]and now I'm in all this[N]trouble. Unbelievable![NXT]`

string_069667 `[DEF]There's something I want[N]to ask of you.[N] What is it?[N] No way.`

string_069695 `[CLR]I want you to[N]find the [PAL:2]Key[N][PAL:0]to this ball and chain.[FIN]A guy with the head[N]of a crab has it.[FIN]Well?[N]Will you look?[N] Yes.[N] No way.`

string_0696FD `[CLR]Well, well.[N]There's a chance for[N]you to get out, too.[N]What a pity![END]`

string_069730 `[DEF]What? Have you[N]changed your mind?[N] Leave it to me.[N] Just called you.`

string_06976C `[CLR][DLY:9]........[N][DLY:0]Are you trying[N]to bug me?[END]`

string_069790 `[CLR]Heh, heh. Thanks.[N]A sensible guy.[N]You'll be successful.[FIN]OK? I'll distract the[N]guard. Go inside[N]and use the [PAL:2]Trolley [PAL:0][N]to escape.[FIN]On three[N]start moving.[N][DLY:9]...[DLY:1]Ready?[N][PAU:3C]One..[PAU:3C]Two...[PAU:3C]Three![DLY:0][END]`

string_069845 `[DEF]What are you doing?![N]I said go![N][DLY:1]Hey, hey![DLY:0][END]`