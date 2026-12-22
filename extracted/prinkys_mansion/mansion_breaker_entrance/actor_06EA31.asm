?BANK 06

---------------------------------------------

actor_06EA31 [
  actor < #00, #00, #49, #00, #01, {

  code_06EA36:
    COP [gate_flag] ( #$817D )
    COP [set_interact] ( &code_06EAED )
    COP [solid_on]
    COP [set_focus_bind] ( #$004A, #$0002 )
    COP [mask_input] ( #$FF50 )
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_06EAF2 )
    COP [gosub] ( &code_06EADD )
    COP [show_dialog] ( &string_06EB36 )
    COP [gosub] ( &code_06EADD )
    COP [show_dialog] ( &string_06EB6F )
    COP [gosub] ( &code_06EADD )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06EBBB )
    COP [unmask_input] ( #$FF50 )

  loc_06EA73:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8002, &code_06EA80 )
    BRA loc_06EA73
} >
]

code_06EA80 {
    COP [mask_input] ( #$FF50 )
    COP [set_flag] ( #$8003 )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_06EC25 )
    COP [set_flag] ( #$8004 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0010 )
}

code_06EA9E {
    COP [walk_to_x] ( #1B, #01, #26 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_06EA9E

  loc_06EAAB:
    COP [walk_to_y] ( #18, #01, #27 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06EAAB

  loc_06EAB8:
    COP [walk_to_x] ( #1B, #01, #2A )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06EAB8

  loc_06EAC5:
    COP [walk_to_y] ( #18, #01, #2C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_06EAC5

  loc_06EAD2:
    COP [set_flag] ( #$817D )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_06EADD {
    COP [set_flag] ( #$8001 )
    COP [set_anim_spd] ( #14, #08 )
    COP [wait_anim_frames]
    COP [set_flag] ( #$0001 )
    COP [return]
}

code_06EAED {
    COP [show_dialog] ( &string_06EC3C )
    RTL 
}

string_06EAF2 `[DEF][PAL:2]Soldier A:[N][PAL:0]...Really,[N][PAU:1E]I [PAU:1E]saw them...[N][PAL:2]Dolls[PAL:0] were walking...[END]`

string_06EB36 `[DEF][PAL:2]Soldier B:[N][PAL:0]I hear[N][PAU:1E]voices, but, no one[N]is there...[END]`

string_06EB6F `[DEF][PAL:2]Soldier C:[N][PAL:0]I saw a man wearing[N][PAU:1E]a black cloak[N]suddenly [PAU:3C]disappear...[END]`

string_06EBBB `[DEF][PAL:2]Soldier A:[N][PAL:0]Even the guards are[N]scared out of their minds.[FIN]As a joke, the[N][PAL:2]Breaker[PAL:0] was[N]flipped, and they cried.[END]`

string_06EC25 `[DFT][N]Wah - a - a - a - h![END]`

string_06EC3C `[DEF][TPL:8]Noisy, isn't it. [PAU:1E]All this[N]talk is scaring me,[N]cut it out![END]`