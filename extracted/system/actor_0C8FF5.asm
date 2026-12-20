?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0C8FF5 [
  actor < #00, #00, #69, #80, #00, {

  code_0C8FFA:
    COP [set_tile_at] ( #00, #$EBFF )
    COP [gate_flag] ( #$0014 )
    COP [set_tile_at] ( #00, #$EAFF )
    COP [set_interact] ( &code_0C9026 )

  loc_0C900C:
    COP [yield]
    RTL 
} >
]

code_0C900F {
    COP [delay_frames] ( #$0005 )
    COP [set_tile_at] ( #00, #$EAFF )
    COP [unmask_input] ( #$FF50 )
    BRA loc_0C900C

  loc_0C901E:
    COP [set_tile_at] ( #00, #$EBFF )
    COP [destroy_self]
    RTL 
}

code_0C9026 {
    COP [set_tile_at] ( #00, #$EBFF )
    COP [mask_input] ( #$FF50 )
    COP [branch_if_flag] ( #$8019, &code_0C9080 )
    COP [queue_player_script] ( #07, &code_0C903B )
    RTL 
}

code_0C903B {
    COP [show_dialog] ( &string_0C90B8 )
    COP [show_dialog] ( &string_0C9175 )
    STZ $30
    COP [give_reward] ( #$C081 )
    COP [show_dialog] ( &string_0C90D6 )
    COP [add_gp] ( #$2000 )
    COP [set_flag] ( #$8019 )
    COP [delay_frames] ( #$0005 )
    COP [set_tile_at] ( #00, #$EAFF )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_0C9076
    RTL 

  loc_0C9076:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [unmask_input] ( #$FF50 )
    BRA loc_0C900C
}

code_0C9080 {
    COP [queue_player_script] ( #06, &code_0C9086 )
    RTL 
}

code_0C9086 {
    COP [show_dialog] ( &string_0C90B8 )

  loc_0C908A:
    COP [show_dialog] ( &string_0C917B )
    COP [choice_menu] ( #$0004, &code_list_0C9095 )
    RTL 
}

code_list_0C9095 [
  &code_0C90B1   ;00
  &code_0C909F   ;01
  &code_0C90A5   ;02
  &code_0C90AB   ;03
  &code_0C90B1   ;04
]

code_0C909F {
    COP [show_dialog] ( &string_0C91B8 )
    BRA loc_0C908A
}

code_0C90A5 {
    COP [show_dialog] ( &string_0C928C )
    BRA loc_0C908A
}

code_0C90AB {
    COP [show_dialog] ( &string_0C93FF )
    BRA loc_0C908A
}

code_0C90B1 {
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    JMP $&code_0C900F
}

string_0C90B8 `[DEF] [NAM:0] reads the [N][PAL:2] “[TPL:1C] Book”[PAL:0].[NXT]`

string_0C90D6 `[DEF] [NAM:0] understood[N] [TPL:1D].[N][PAU:3C][PAL:2][DLY:5] Now you can make a [N] [TPL:1C]![FIN][PAL:0][DLY:0] When he looks at the[N] last page of the book,[N][PAL:2] 2000 GP[PAL:0] are there.[FIN] [NAM:0] found[N][PAL:2] 2000 GP[PAL:0].`

string_0C9159 `[DEF] [NAM:0] reread[N][PAL:2] “[TPL:1A] Book”.[PAL:0][NXT]`

string_0C9175 `[DEF][STR:@string_0C91BE][END]`

string_0C917B `[DEF] 1. Robots[N] 2. Robot Parameters[N] 3. Robot Traits[N] Finished reading.`

string_0C91B8 `[CLR][STR:@string_0C91BE][NXT]`

string_0C91BE `“I'm leaving information[N] about [TPL:1D] here[N] in this book.[FIN] A [TPL:1C] is not just[N] a tool,[FIN] it is an ally[N] who can do things[N] that humans can't[N] do themselves.[FIN] Like friends,[N] [TPL:1D] can be trusted.[FIN] [TPL:1D] will help[N] you like friends[N] do sometimes.”`

string_0C928C `[CLR]“[TPL:1A]'s Parameter[N][PAL:2] Program Points[PAL:0] - [N] How to allocate Robot's[N] capacity, and vary it.[FIN][PAL:2] Power[PAL:0] - If this is raised,[N] it increases enemy[N] damage.[FIN][PAL:2] Guard[PAL:0] - If this is raised,[N] you will suffer less[N] damage.[FIN][PAL:2] Speed[PAL:0] - If this is raised,[N] You can avoid attacks.[FIN][PAL:2] Charge[PAL:0] - If this is[N] raised, increases[N] rate of recovery.[FIN] If you understand your[N] enemy's traits and[N] condition, you can use[N] your robots well.”[NXT]`

string_0C93FF `[CLR]“You can register[N] up to 3 Robots, but[N] #2 and #3 will[N] have their own traits.[FIN] #2 can fight close in,[N] #3 has a strong special[N] attack. Use each one[N] accordingly.”[NXT]`