?BANK 05

?INCLUDE 'actor_05FBEB'

---------------------------------------------

actor_059D37 [
  actor < #00, #00, #49, #00, #00, {

  code_059D3C:
    COP [branch_if_flags] ( #$1129, #$012A, &code_059D94 )
    COP [gate_flag_expr] ( #$1024, #$0021 )
    COP [branch_if_flags] ( #$1175, #$0024, &code_059D76 )
    COP [npc_spawn_gate]
    COP [solid_on]
    COP [set_interact] ( &code_059DBC )
    COP [set_focus_bind] ( #$804A, &code_059DAA )

  code_059D60:
    COP [npc_idle_guard]
    COP [resume_deferred_interact]
    COP [wait_facing] ( &code_059D60 )
    COP [wander_rect] ( #1E, #2C, #10, #1D )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_059D60
} >
]

code_059D76 {
    COP [teleport_xy_facing] ( #18, #27, #02 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$0001 )

  loc_059D84:
    COP [walk_to_y] ( #04, #11, #30 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_059D84

  loc_059D91:
    COP [destroy_self]
    RTL 
}

code_059D94 {
    COP [teleport_xy_facing] ( #14, #23, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_059E0B )

  code_059D9F:
    COP [wait_facing] ( &code_059D9F )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_059D9F
}

code_059DAA {
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$001E )
    COP [show_dialog] ( &string_05A012 )
    COP [unmask_input] ( #$FF50 )
    BRA code_059D60
}

code_059DBC {
    COP [branch_if_companions] ( #$0002, &actor_05FBEB.code_05FCD2 )
    COP [branch_if_flags] ( #$10D8, #$0115, &code_059E06 )
    COP [branch_if_flag] ( #$80D2, &code_059E01 )
    COP [branch_if_flag] ( #$80BC, &code_059DFC )
    COP [branch_if_flag] ( #$8169, &code_059DF7 )
    COP [branch_if_flag] ( #$8021, &code_059DF2 )
    COP [branch_if_flag] ( #$801D, &code_059DED )
    COP [show_dialog] ( &string_059E16 )
    RTL 
}

code_059DED {
    COP [show_dialog] ( &string_059E5F )
    RTL 
}

code_059DF2 {
    COP [show_dialog] ( &string_059EA6 )
    RTL 
}

code_059DF7 {
    COP [show_dialog] ( &string_059EF3 )
    RTL 
}

code_059DFC {
    COP [show_dialog] ( &string_059F5D )
    RTL 
}

code_059E01 {
    COP [show_dialog] ( &string_059FA0 )
    RTL 
}

code_059E06 {
    COP [show_dialog] ( &string_059FC7 )
    RTL 
}

code_059E0B {
    COP [branch_if_companions] ( #$0002, &actor_05FBEB.code_05FCD2 )
    COP [show_dialog] ( &string_05A02A )
    RTL 
}

string_059E16 `[DEF]This was a peaceful town[N]until the Hackers came[N]Now it's dangerous. Be[N]sure to lock your doors.[END]`

string_059E5F `[DEF]You know [PAL:2]Einst[PAL:0]?[N]He's coming here. I[N]guess he's famous, but[N]I've never heard of him.[END]`

string_059EA6 `[DEF]Are you the one who found[N]the lost children?[FIN]Had I known there[N]was a reward, I[N]would have looked harder.[END]`

string_059EF3 `[DEF]Don't you know?[N]People have gotten[N][PAL:2]Free South Isle Vacation[PAL:0][N]letters in the mail.[FIN]Well, I didn't get one.[N]Why don't these things[N]ever come to me?[END]`

string_059F5D `[DEF]The Mayor has changed.[N]He's started working[N]hard. You never know what[N]might change your life.[END]`

string_059FA0 `[DEF]That great Mayor was[N]a fake. People don't[N]change that easily.[END]`

string_059FC7 `[DEF]While I was walking[N]some kids scared me by[N]blowing on a horn.[N]Was I surprised![END]`

string_05A012 `[DEF]I'm frightened![N]Don't scare me![END]`

string_05A02A `[DEF]A huge light flew to[N]the river bank.[N]I was startled![END]`