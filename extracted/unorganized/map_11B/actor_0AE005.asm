?INCLUDE 'chunk_038000'

---------------------------------------------

actor_0AE005 [
  actor < #01, #00, #49, #00, #00, {

  code_0AE00A:
    COP [encounter_gate] ( #$0000, #$C0ED, $000000, @code_0AE044 )
    COP [gosub_far] ( @chunk_038000.code_03FB43 )
    COP [companion_sprite_reset]
    COP [branch_if_flag] ( #$80EC, &code_0AE044 )
    COP [branch_if_flag] ( #$80EB, &code_0AE03B )
    COP [wait_flag] ( #$0006 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$8005 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
} >
]

code_0AE03B {
    COP [mark_resume]
    COP [branch_if_y_facing] ( #0D, #01, &code_0AE06E )
    RTL 
}

code_0AE044 {
    COP [teleport_xy_facing] ( #07, #0D, #00 )
    COP [solid_on]
    COP [solid_on_at] ( #01, #00 )
    COP [solid_on_at] ( #FF, #00 )

  loc_0AE053:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_y_facing] ( #0D, #01, &code_0AE060 )
    BRA loc_0AE053
}

code_0AE060 {
    COP [branch_if_pad] ( #$0B00, &code_0AE068 )
    BRA loc_0AE053
}

code_0AE068 {
    COP [show_dialog] ( &string_0AE23A )
    BRA loc_0AE0B4
}

code_0AE06E {
    COP [mask_input] ( #$FF50 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0AE0E5 )

  loc_0AE07B:
    COP [walk_to_x] ( #07, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AE07B

  loc_0AE088:
    COP [walk_to_y] ( #04, #11, #0D )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0AE088

  loc_0AE095:
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    COP [branch_if_companions] ( #$0002, &code_0AE0C0 )
    COP [show_dialog] ( &string_0AE118 )
    COP [set_flag] ( #$8001 )
    COP [show_dialog] ( &string_0AE16D )
    COP [set_flag] ( #$8002 )
    COP [show_dialog] ( &string_0AE1F8 )

  loc_0AE0B4:
    LDA #$0201
    TSB $06
    COP [set_flag] ( #$80EC )
    COP [mark_resume]
    RTL 
}

code_0AE0C0 {
    COP [branch_if_flag] ( #$0003, &code_0AE0CC )
    COP [show_dialog] ( &string_0AE0F6 )
    BRA loc_0AE0D0
}

code_0AE0CC {
    COP [show_dialog] ( &string_0AE0F6 )

  loc_0AE0D0:
    COP [start_screen_effect_vy] ( #01, #01, #60, #03 )
    COP [set_flag] ( #$8003 )
    COP [delay_frames] ( #$0020 )
    COP [unmask_input] ( #$FF50 )
    JMP $&code_0AE03B
}

string_0AE0E5 `[DEF][TPL:A]Who's there?![END]`

string_0AE0F6 `[DEF][TPL:A]Why is there a[N]mouse in here?![N]It's too much![END]`

string_0AE118 `[DEF][TPL:A]... What?[N]Return the [TPL:0]?[N]Are you crazy?[FIN]Ha ha ha.[N]That's so ridiculous![N]The joke of the century![NXT]`

string_0AE16D `[DEF][TPL:B]He's gathered 3 [TPL:0][N]by himself...[FIN][TPL:A]... What?[FIN]Why would you treat[N]my cute little helper[N]so harshly!?[FIN]I won't forget what you[N]said. Rose, get back.[N]I will take care of this.[NXT]`

string_0AE1F8 `[DEF][TPL:A]Are you OK, kid?[N]I will help you get[N]revenge on Blackmore.[FIN]Prepare yourself![END]`

string_0AE23A `[DEF][TPL:A]You don't give up easily.[N]This is the end of you![END]`