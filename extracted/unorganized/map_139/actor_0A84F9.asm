?BANK 0A

?INCLUDE 'actor_05A28E'
?INCLUDE 'actor_0A8010'

---------------------------------------------

actor_0A84F9 [
  actor < #00, #00, #49, #00, #00, {

  code_0A84FE:
    COP [branch_if_flags] ( #$118B, #$018C, &code_0A857A )
    COP [branch_if_flags] ( #$135C, #$018C, &code_0A852A )
    COP [npc_spawn_gate]
    COP [solid_on]
    COP [set_interact] ( &code_0A8591 )

  code_0A8516:
    COP [npc_idle_guard]
    COP [wait_facing] ( &code_0A8516 )
    COP [wander_rect] ( #18, #1E, #17, #1B )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_0A8516
} >
]

code_0A852A {
    COP [teleport_xy_facing] ( #18, #17, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_0A85DC )

  code_0A8535:
    COP [branch_if_flag] ( #$8002, &code_0A8546 )
    COP [wait_facing] ( &code_0A8535 )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0A8535
}

code_0A8546 {
    COP [walk_to_x] ( #07, #11, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0A8546

  loc_0A8553:
    COP [walk_to_y] ( #04, #11, #11 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A8553

  loc_0A8560:
    COP [walk_to_x] ( #07, #11, #1A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A8560

  loc_0A856D:
    COP [walk_to_y] ( #04, #11, #0F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0A856D
}

code_0A857A {
    COP [teleport_xy_facing] ( #1A, #0F, #00 )
    LDA #$0100
    TSB $08
    COP [solid_on]
    COP [set_interact] ( &actor_0A8010.code_0A8121 )

  loc_0A858A:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA loc_0A858A
}

code_0A8591 {
    COP [branch_if_companions] ( #$0002, &code_0A85E1 )
    COP [branch_if_flag] ( #$8001, &code_0A85A8 )
    COP [branch_if_flag] ( #$80FF, &code_0A85B1 )
    COP [show_dialog] ( &string_0A8606 )
    RTL 
}

code_0A85A8 {
    COP [show_dialog] ( &string_0A8826 )
    COP [set_flag] ( #$8002 )
    RTL 
}

code_0A85B1 {
    COP [branch_if_flag] ( #$8007, &code_0A85D2 )
    COP [branch_if_flag] ( #$835F, &code_0A85D7 )
    COP [branch_if_focus_id] ( #52, &code_0A85C7 )
    COP [show_dialog] ( &string_0A8689 )
    RTL 
}

code_0A85C7 {
    COP [show_dialog] ( &string_0A86E7 )
    COP [choice_menu] ( #$0202, &code_list_0A85E6 )
    RTL 
}

code_0A85D2 {
    COP [show_dialog] ( &string_0A875C )
    RTL 
}

code_0A85D7 {
    COP [show_dialog] ( &string_0A878A )
    RTL 
}

code_0A85DC {
    COP [show_dialog] ( &string_0A8853 )
    RTL 
}

code_0A85E1 {
    COP [show_dialog] ( &string_0A88A4 )
    RTL 
}

code_list_0A85E6 [
  &code_0A85EC   ;00
  &code_0A85F1   ;01
  &code_0A85EC   ;02
]

code_0A85EC {
    COP [show_dialog] ( &string_0A87C5 )
    RTL 
}

code_0A85F1 {
    COP [show_dialog] ( &string_0A87DE )
    COP [release_id] ( #52 )
    COP [set_flag] ( #$8007 )
    COP [set_flag] ( #$835F )
    COP [set_resume] ( @code_0A8516 )
    RTL 
}

string_0A8606 `[DEF]I saw a huge light[N][PAU:14]fall down by the river!![FIN]I wanted to go see it, but[N]Mama said it's dangerous.[N]But the boys got to go!![N][PAU:14]They get to do everything![END]`

string_0A8689 `[DEF]I spread[PAU:A][N][PAL:2]Flower seeds[PAL:0][N]around the town.[N]I want flowers everywhere![FIN]But I wonder where[N]my seeds are?[END]`

string_0A86E7 `[DEF]...[PAU:14]Are those[N][PAL:2]Flower seeds[PAL:0]?[N]I want to plant lots of[N]flowers around town![FIN]Say, [N][PAU:14]could I have those?[N] Sure, take them.[N] Not a chance.`

string_0A875C `[DEF]When will the flowers[N]bloom? Won't the town[N]be pretty then?[END]`

string_0A878A `[DEF]I planted those seeds[N]all over town.[N]When will they bloom?[N]I love them![END]`

string_0A87C5 `[CLR]What a stingy man![N][PAU:28]Hmph![END]`

string_0A87DE `[CLR]Really?![N]You're a good person![N]I'll plant them![FIN] [NAM:0][N] gave her the[PAL:2] Flower Seeds[PAL:0].[END]`

string_0A8826 `[DEF]Wait![PAU:1E] Where are you[N]taking my dog![N][PAU:1E]Turbo!![N]Come here![END]`

string_0A8853 `[DEF]Even if the Mayor's house[N]is beautiful, if the[N]person inside is not[N]great it means nothing.[END]`

string_0A88A4 `[DEF][STR:@actor_05A28E.string_05A401][END]`