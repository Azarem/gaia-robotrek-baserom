?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0ACA83 [
  actor < #10, #00, #49, #00, #00, {

  code_0ACA88:
    COP [branch_if_flag] ( #$80FA, &code_0ACC5B )
    COP [branch_if_flags] ( #$10F9, #$00FA, &code_0ACB9C )
    COP [branch_if_flags] ( #$10E8, #$00E9, &code_0ACB55 )
    COP [gate_flag] ( #$80E9 )

  code_0ACAA2:
    COP [solid_on]
    LDA #$0100
    TRB $08
    COP [set_interact] ( &code_0ACC97 )

  code_0ACAAD:
    COP [branch_if_companions] ( #$0002, &code_0ACAC5 )
    COP [branch_if_flag] ( #$8002, &code_0ACAE1 )
    COP [wait_facing_anim] ( #10, &code_0ACAAD )
    COP [set_anim] ( #11 )
    COP [wait_anim_done]
    BRA code_0ACAAD
} >
]

code_0ACAC5 {
    LDA #$0100
    TSB $08
    COP [set_interact] ( &code_0ACCA6 )

  loc_0ACACE:
    COP [branch_if_flag] ( #$8002, &code_0ACAE1 )
    COP [branch_if_companions] ( #$0000, &code_0ACAA2 )
    COP [set_anim] ( #11 )
    COP [wait_anim_done]
    BRA loc_0ACACE
}

code_0ACAE1 {
    COP [mark_resume]
    COP [set_anim] ( #10 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$8005, &code_0ACAF0 )
    BRA code_0ACAAD
}

code_0ACAF0 {
    COP [walk_to_x] ( #17, #11, #19 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0ACAF0

  loc_0ACAFD:
    COP [walk_to_y] ( #14, #11, #06 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ACAFD

  loc_0ACB0A:
    COP [walk_to_x] ( #16, #12, #18 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ACB0A

  loc_0ACB17:
    COP [start_screen_effect_vy] ( #11, #01, #10, #02 )

  loc_0ACB1D:
    COP [walk_to_x] ( #16, #12, #17 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_0ACB1D

  loc_0ACB2A:
    COP [show_dialog_now] ( &chunk_018000.string_01CE1F )
    COP [set_anim] ( #11 )
    COP [wait_anim_done]
    COP [show_dialog] ( &string_0ACE81 )
    COP [set_flag] ( #$8003 )
    COP [show_dialog] ( &string_0ACEA3 )
    COP [delay_frames] ( #$0020 )
    COP [set_flag] ( #$80E8 )
    COP [queue_sfx_2] ( #27 )
    COP [request_map] ( #$0127, #08, #01, #2B, #19 )
    COP [mark_resume]
    RTL 
}

code_0ACB55 {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [teleport_xy_facing] ( #18, #05, #02 )
    COP [set_anim] ( #12 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$0078 )
    COP [show_dialog] ( &string_0ACF03 )
    COP [set_flag] ( #$8004 )
    COP [set_anim] ( #11 )
    COP [wait_anim_done]
    COP [delay_frames] ( #$003C )
    COP [queue_sfx_2] ( #27 )
    COP [repeat_begin] ( #$0032 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [set_flag] ( #$80E9 )
    COP [unmask_input] ( #$FF50 )
    COP [destroy_self]
    RTL 
}

code_0ACB9C {
    COP [set_flag] ( #$8000 )
    COP [mask_input] ( #$FF50 )
    COP [teleport_xy_facing] ( #18, #05, #02 )
    COP [set_anim] ( #10 )
    COP [wait_anim_done]
    COP [repeat_begin] ( #$0050 )
    LDA #$2000
    TSB $06
    COP [yield]
    LDA #$2000
    TRB $06
    COP [repeat_yield]
    COP [delay_frames] ( #$003C )
    COP [show_dialog] ( &string_0ACFB6 )
    COP [start_screen_effect] ( #03, #03, #01 )
    COP [set_anim] ( #12 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$80F5, &code_0ACC0F )
    COP [show_dialog] ( &string_0AD0CA )
    COP [claim_id] ( #4F, &code_0ACC49 )
    COP [show_dialog] ( &string_0AD1BD )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_0ACBFD
    RTL 

  loc_0ACBFD:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [set_flag] ( #$81C2 )
    COP [set_flag] ( #$80FA )
    COP [unmask_input] ( #$FF50 )
    BRA code_0ACC60
}

code_0ACC0F {
    COP [show_dialog] ( &string_0ACFD2 )
    COP [set_flag] ( #$8007 )
    COP [show_dialog] ( &string_0AD010 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_0ACC33
    RTL 

  loc_0ACC33:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [add_gp] ( #$0500 )
    COP [set_flag] ( #$80FA )
    COP [set_flag] ( #$0007 )
    COP [unmask_input] ( #$FFF0 )
    BRA code_0ACC60
}

code_0ACC49 {
    COP [show_dialog] ( &string_0AD1D6 )
    COP [set_flag] ( #$80FA )
    COP [unmask_input] ( #$FF50 )
    COP [set_resume] ( @code_0ACC60 )
    RTL 
}

code_0ACC5B {
    COP [teleport_xy_facing] ( #18, #05, #01 )
}

code_0ACC60 {
    COP [solid_on]
    COP [set_interact] ( &code_0ACCAB )
    LDA #$0100
    TRB $08

  code_0ACC6B:
    COP [mark_resume]
    COP [branch_if_companions] ( #$0002, &code_0ACC7F )
    COP [wait_facing_anim] ( #10, &code_0ACC6B )
    COP [set_anim] ( #11 )
    COP [wait_anim_done]
    BRA code_0ACC6B
}

code_0ACC7F {
    LDA #$0100
    TSB $08
    COP [set_interact] ( &code_0ACCA6 )

  loc_0ACC88:
    COP [mark_resume]
    COP [branch_if_companions] ( #$0000, &code_0ACC60 )
    COP [set_anim] ( #11 )
    COP [wait_anim_done]
    BRA loc_0ACC88
}

code_0ACC97 {
    COP [set_flag] ( #$81C3 )
    COP [show_dialog] ( &string_0ACD04 )
    COP [choice_menu] ( #$0202, &code_list_0ACCF4 )
    RTL 
}

code_0ACCA6 {
    COP [show_dialog] ( &string_0ACE3B )
    RTL 
}

code_0ACCAB {
    COP [branch_if_flags] ( #$10F6, #$01C2, &code_0ACCBD )
    COP [show_dialog] ( &string_0AD1F6 )
    RTL 
}

code_0ACCB8 {
    COP [show_dialog] ( &string_0AD1D6 )
    RTL 
}

code_0ACCBD {
    COP [claim_id] ( #4F, &code_0ACCB8 )
    COP [show_dialog] ( &string_0AD1A4 )
    COP [show_dialog] ( &string_0AD1BD )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_0ACCE2
    RTL 

  loc_0ACCE2:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [set_flag] ( #$81C2 )
    COP [unmask_input] ( #$FFF0 )
    COP [set_resume] ( @code_0ACC60 )
    RTL 
}

code_list_0ACCF4 [
  &code_0ACCFF   ;00
  &code_0ACCFA   ;01
  &code_0ACCFF   ;02
]

code_0ACCFA {
    COP [show_dialog] ( &string_0ACD91 )
    RTL 
}

code_0ACCFF {
    COP [show_dialog] ( &string_0ACDA4 )
    RTL 
}

string_0ACD04 `[DEF]My name is [PAL:2]Dr.G[PAL:0].[N]I'm a computer engineer.[N]I programmed this whole[N]Hacker computer.[FIN]Want to hear about[N]my latest invention?[N] Tell me.[N] Not really.`

string_0ACD91 `[CLR]OK, I will tell you.[N][JMP:&string_0ACDA4+M]`

string_0ACDA4 `[CLR]Just listen to me.[N][::]A [PAL:2]Humans entering[N]computers project[PAL:0][N]is under way.[FIN]First a [PAL:2]Mouse[PAL:0][N]experiment is necessary.[N]But there's no mice here.[N]Want to be my subject?[END]`

string_0ACE3B `[DEF]Something [PAL:3]squeaked[PAL:0]![N]Assistant A! No funny[N]noises! It bothers me.[END]`

string_0ACE81 `[DEF][TPL:16]Assistant A! Know the[N]procedure?[NXT]`

string_0ACEA3 `[DEF][TPL:17]Yes, Dr.G! I fasten[N]this to him![FIN]It's easier than[N]washing your pants![FIN][PAL:2][N] [NAM:0]'s ear has[N] something attached![PAL:0][END]`

string_0ACF03 `[DEF][TPL:16]Assistant A! Look![N]The mouse came back![FIN][TPL:17]It's a was success![N]Dr.G![N]Congratulations![FIN][TPL:16]Quick! Take the[N]stuff off of him! Let's[N]go into the computer![FIN][TPL:17]Yes, sir, Dr.G![N]It's easier than washing[N]your pants![END]`

string_0ACFB6 `[DEF][TPL:16]Oh, we managed to[N]get out...[NXT]`

string_0ACFD2 `[DEF]OK, OK. I will keep[N]my promise![N]Assistant A! Do you[N]have any money!?[NXT]`

string_0AD010 `[DEF][TPL:17]What?[PAU:14] What?[PAU:14] What?[N][PAU:3C]M...my money!?[FIN][TPL:16]The Assistant's money is[N]the Doctor's money! Give[N]him all you have![FIN][TPL:17]I ... I understand.[N][PAU:3C]I don't make much money,[N]this is all I have...[FIN] [NAM:0] received [PAL:2]500 GP[PAL:0]!`

string_0AD0CA `[DEF]Oh, I remember. The man[N]in the white suit.[FIN]His memory is in the[N][PAL:2]Mainframe[PAL:0].[N]It was saved there.[FIN]But my [N][PAL:2]Protector[PAL:0] is[N]guarding it. It won't be[N]easy to get in there.[FIN]Well, do what you can.[N]It will be a good chance[N]to test the circuit.[N]I will give you this.[NXT]`

string_0AD1A4 `[DEF]That was the key[N]I will give to you![NXT]`

string_0AD1BD `[DEF] [NAM:0] received the [PAL:2]Key![PAL:0]`

string_0AD1D6 `[DEF]Your inventory is[N]full. I can't give[N]you the key.[END]`

string_0AD1F6 `[DEF]I'm done now, I'm going[N]home. I'm busy with[N]my next project![END]`