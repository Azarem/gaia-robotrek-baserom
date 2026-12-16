?BANK 05

?INCLUDE 'actor_05A72B'

---------------------------------------------

actor_05955F [
  actor < #00, #00, #49, #00, #00, {

  code_059564:
    COP [gate_flag] ( #$812A )
    COP [branch_if_flag] ( #$8129, &code_05962C )
    COP [gate_flag_expr] ( #$1024, #$0021 )
    COP [branch_if_flags] ( #$1175, #$0024, &code_0595BE )
    COP [npc_spawn_gate]
    COP [set_interact] ( &code_05966B )
    COP [set_focus_bind] ( #$004A, &code_059597 )

  code_059588:
    COP [npc_idle_guard]
    COP [solid_on]
    COP [wait_facing] ( &code_059588 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_059588
} >
]

code_059597 {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_059A31 )
    COP [unmask_input] ( #$FF50 )
    COP [solid_off]
    COP [claim_follower_slot]

  loc_0595AB:
    COP [mark_resume]
    COP [follower_step_anim] ( #08, #00, #09, #$FFFF )
    COP [wait_anim_frames]
    BRA loc_0595AB

  loc_0595B8:
    RTL 
}

code_0595B9 {
    STX $02, Y
    MVP #$80, #$CA
}

code_0595BE {
    COP [set_flag] ( #$8000 )
    COP [teleport_xy_facing] ( #17, #26, #00 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_0597FD )
    COP [set_flag] ( #$8001 )
    COP [solid_off]
    COP [delay_frames] ( #$003C )

  loc_0595DD:
    COP [walk_to_y] ( #04, #11, #2C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0595DD

  loc_0595EA:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_059878 )
    COP [set_flag] ( #$8024 )
    COP [set_flag] ( #$83D4 )
    COP [solid_off]
    STZ $30

  loc_0595FF:
    COP [walk_seeks] ( #00, #03, #04, #11 )
    COP [wait_anim_done]
    BRA loc_0595FF

  loc_059609:
    COP [walk_to_y] ( #04, #11, #30 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_059609

  loc_059616:
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_05961D {
    COP [set_flag] ( #$80C3 )
    COP [request_map] ( #$0013, #04, #00, #08, #06 )
    COP [mark_resume]
    RTL 
}

code_05962C {
    COP [set_flag] ( #$8000 )
    COP [teleport_xy_facing] ( #12, #27, #01 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_059A8A )

  loc_059646:
    COP [walk_to_x] ( #0B, #01, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_059646

  loc_059653:
    COP [walk_to_y] ( #08, #01, #30 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_059653

  loc_059660:
    COP [unmask_input] ( #$FF50 )
    COP [set_flag] ( #$812A )
    COP [destroy_self]
    RTL 
}

code_05966B {
    COP [branch_if_companions] ( #$0002, &code_0596D9 )
    COP [branch_if_flag] ( #$8115, &code_0596D4 )
    COP [branch_if_flags] ( #$10D8, #$0115, &code_0596CF )
    COP [branch_if_flag] ( #$80CE, &code_0596CA )
    COP [branch_if_flags] ( #$10BC, #$00C0, &code_0596C0 )
    COP [branch_if_flag] ( #$80C0, &code_0596B2 )
    COP [branch_if_flag] ( #$8021, &code_0596AD )
    COP [branch_if_flag] ( #$8016, &code_0596A8 )
    COP [show_dialog] ( &string_0596DE )
    COP [set_flag] ( #$8016 )
    RTL 
}

code_0596A8 {
    COP [show_dialog] ( &string_059792 )
    RTL 
}

code_0596AD {
    COP [show_dialog] ( &string_0597D3 )
    RTL 
}

code_0596B2 {
    COP [show_dialog] ( &string_0598F0 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_05961D )
    RTL 
}

code_0596C0 {
    COP [show_dialog] ( &string_059926 )
    COP [set_resume] ( @actor_05A72B.code_05A771 )
    RTL 
}

code_0596CA {
    COP [show_dialog] ( &string_059946 )
    RTL 
}

code_0596CF {
    COP [show_dialog] ( &string_059996 )
    RTL 
}

code_0596D4 {
    COP [show_dialog] ( &string_0599E7 )
    RTL 
}

code_0596D9 {
    COP [show_dialog] ( &string_059A52 )
    RTL 
}

string_0596DE `[DEF]Are you Dr.Akihabara's[N]son? They say[N]you just moved to[N]this town.[FIN]Your father's inventions[N]certainly caused me[N]a lot of trouble.[FIN]You might cause a lot[N]of trouble too.[N]I don't care how old[FIN]you are. If you mess up,[N]I'll get you.[N]Watch it![END]`

string_059792 `[DEF]You've got nothing to[N]say? But your father[N]caused a lot of problems.[N]You're a sly one, too.[END]`

string_0597D3 `[DEF]Hmmph...[N]You'll probably be a[N]little more useful[N]than your father.[END]`

string_0597FD `[DF2]...Anyway, it will be[N]lots of trouble,[N]but for the sake of[N]the children's lives...[FIN]Please help.[N]But be careful, it's very[N]dangerous by the river.[N][PAU:1E]Well, let's go.[END]`

string_059878 `[DFT]What?[N][PAU:14]What happened?[N][PAU:1E]The children ran off[N]toward the riverside.[FIN]There are landslides, and[N]Hackers are afoot, I'm[N]going out to get them.[N][PAU:1E]Ah, finally![END]`

string_0598F0 `[DEF]Hey! Why are you[N]hanging around a[N]place like this!?[N][PAU:1E]Go back to jail!![END]`

string_059926 `[DEF]Hey! Are you the [PAU:28]wanted man[N][NAM:0]?[FIN][JMP:&actor_05A72B.string_05A7B3+M]`

string_059946 `[DEF]I heard about you.[FIN]I'm embarrassed about[N]ignoring[N]the facts and arresting[N]an innocent man...[END]`

string_059996 `[DEF]The kids have been[N]terrozing folks[N]with a strange horn.[FIN]Somehow I'm going to[N]have to catch them![END]`

string_0599E7 `[DEF]Those kids have[N]mended their ways.[N]If everyone would do that,[N]they wouldn't need police.[END]`

string_059A31 `[DEF]Hey, you! You're[N]mocking the police![END]`

string_059A52 `[DEF]Hey, a mouse...[N]Even a mouse gets[N]the same punishment[N]if you're bad![END]`

string_059A8A `[DEF][TPL:18]...I'm asking you about[N]the light![FIN][PAL:2]Boy:[N][PAL:0]Why can't I go to[N]the river? I want to[N]see what fell![FIN][PAL:2]Policeman:[N][PAL:0]Everyone, calm down![N][PAU:1E]A [PAL:2]Light[PAL:0] fell by the [PAL:2]Cave[PAL:0].[FIN]We don't know what[N]it was. It's dangerous to[N]go there! Everyone wait[N]here, I'll check it out.[END]`