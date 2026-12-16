?INCLUDE 'chunk_018000'

---------------------------------------------

actor_05A9DD [
  actor < #00, #00, #49, #00, #00, {

  code_05A9E2:
    COP [branch_if_flag] ( #$8130, &code_05AB27 )
    COP [branch_if_flag] ( #$8128, &code_05AB11 )
    COP [branch_if_flag] ( #$812D, &code_05AADC )
    COP [branch_if_flags] ( #$1033, #$0183, &code_05AAA3 )
    COP [gate_flag] ( #$8020 )
    COP [branch_if_flag] ( #$8014, &code_05AA43 )
    COP [branch_if_flag] ( #$81AA, &code_05AA25 )
    COP [teleport_xy_facing] ( #04, #29, #02 )
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$01AA )
    COP [set_anim_spd_vy] ( #04, #02, #11 )
    COP [wait_anim_frames]
    COP [unmask_input] ( #$FF50 )
} >
]

code_05AA25 {
    COP [solid_on]
    COP [set_interact] ( &code_05AB3D )

  code_05AA2B:
    COP [wait_facing] ( &code_05AA2B )
    COP [branch_if_flag] ( #$8001, &code_05AA43 )
    COP [wander_rect] ( #05, #09, #24, #29 )
    COP [step_begin]
    COP [wait_anim_frames]
    COP [step_end]
    BRA code_05AA2B
}

code_05AA43 {
    COP [teleport_xy_facing] ( #04, #38, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_05ABE5 )

  code_05AA4E:
    COP [wait_facing] ( &code_05AA4E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_05AA4E

  code_05AA59:
    COP [mask_input] ( #$FF50 )
    COP [solid_off]
    STZ $30

  loc_05AA61:
    COP [walk_seeks] ( #00, #02, #04, #11 )
    COP [wait_anim_done]
    BRA loc_05AA61

  loc_05AA6B:
    COP [walk_to_y] ( #04, #11, #3C )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05AA6B

  loc_05AA78:
    COP [walk_to_x] ( #07, #11, #07 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05AA78

  loc_05AA85:
    COP [set_anim_spd] ( #01, #10 )
    COP [wait_anim_frames]
    COP [show_dialog] ( &string_05AD50 )
    COP [set_flag] ( #$8003 )

  loc_05AA93:
    COP [walk_to_y] ( #04, #11, #40 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05AA93

  loc_05AAA0:
    COP [destroy_self]
    RTL 
}

code_05AAA3 {
    COP [teleport_xy_facing] ( #07, #38, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_05AB42 )

  code_05AAAE:
    COP [wait_facing_anim] ( #0C, &code_05AAAE )
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_05AAAE

  code_05AABA:
    COP [solid_off]
    STZ $30

  loc_05AABE:
    COP [walk_seeks] ( #00, #03, #10, #11 )
    COP [wait_anim_done]
    BRA loc_05AABE

  loc_05AAC8:
    COP [walk_to_y] ( #10, #11, #3F )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA loc_05AAC8

  loc_05AAD5:
    COP [set_flag] ( #$8183 )
    COP [destroy_self]
    RTL 
}

code_05AADC {
    COP [set_flag] ( #$8000 )
    COP [teleport_xy_facing] ( #05, #29, #02 )
    COP [solid_on]
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [wait_flag] ( #$01C1 )
    COP [set_flag] ( #$012C )
    COP [show_dialog] ( &string_05AE24 )
    COP [unmask_input] ( #$FF50 )

  loc_05AAFC:
    COP [set_anim] ( #02 )
    COP [wait_anim_done]
    COP [branch_if_pad] ( #$0100, &code_05AB09 )
    BRA loc_05AAFC
}

code_05AB09 {
    COP [show_dialog] ( &string_05AFC0 )
    COP [set_flag] ( #$8128 )
}

code_05AB11 {
    COP [teleport_xy_facing] ( #05, #29, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_05AB55 )

  code_05AB1C:
    COP [wait_facing] ( &code_05AB1C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05AB1C
}

code_05AB27 {
    COP [teleport_xy_facing] ( #07, #2C, #01 )
    COP [solid_on]
    COP [set_interact] ( &code_05AB60 )

  code_05AB32:
    COP [wait_facing] ( &code_05AB32 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_05AB32
}

code_05AB3D {
    COP [show_dialog] ( &string_05ABF8 )
    RTL 
}

code_05AB42 {
    COP [show_dialog] ( &string_05AD65 )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_05AABA )
    RTL 
}

code_05AB55 {
    COP [branch_if_companions] ( #$0002, &code_05ABE0 )
    COP [show_dialog] ( &string_05AFF0 )
    RTL 
}

code_05AB60 {
    COP [branch_if_flag] ( #$0131, &code_05AB80 )
    COP [branch_if_flag] ( #$8133, &code_05AB7B )
    COP [set_flag] ( #$0132 )
    COP [show_dialog] ( &string_05B028 )
    COP [choice_menu] ( #$0202, &code_list_05AB85 )
    RTL 
}

code_05AB7B {
    COP [show_dialog] ( &string_05B0E6 )
    RTL 
}

code_05AB80 {
    COP [show_dialog] ( &string_05B164 )
    RTL 
}

code_list_05AB85 [
  &code_05AB91   ;00
  &code_05AB8B   ;01
  &code_05AB91   ;02
]

code_05AB8B {
    COP [show_dialog] ( &string_05B084 )
    BRA loc_05AB95
}

code_05AB91 {
    COP [show_dialog] ( &string_05B05D )

  loc_05AB95:
    COP [show_dialog] ( &string_05B0AE )
    COP [branch_if_slots_below] ( #03, &code_05ABDB )
    COP [show_dialog] ( &string_05B187 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_05ABBA
    RTL 

  loc_05ABBA:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [claim_id] ( #60, &code_05ABDB )
    COP [claim_id] ( #61, &code_05ABDB )
    COP [claim_id] ( #62, &code_05ABDB )
    COP [set_flag] ( #$8133 )
    COP [unmask_input] ( #$FF50 )
    COP [set_resume] ( @code_05AB32 )
    RTL 
}

code_05ABDB {
    COP [show_dialog] ( &string_05B1FB )
    RTL 
}

code_05ABE0 {
    COP [show_dialog] ( &string_05B231 )
    RTL 
}

code_05ABE5 {
    COP [show_dialog] ( &string_05AC2B )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FF50 )
    COP [set_resume] ( @code_05AA59 )
    RTL 
}

string_05ABF8 `[DEF][TPL:2]Are you going to talk to[N]the Mayor today? Hurry,[N]before it gets dark.[END]`

string_05AC2B `[DEF][TPL:2]Oh, [NAM:0].[N]Finished your visit?[FIN]This book? It's been in[N]our family for ages.[N][PAL:2]The [TPL:1C] Book[PAL:0].[N]I'll leave it for you.[FIN]Now, Making a [TPL:1C] will[N]be your first job.[N]Read this, and build one.[FIN]Well...[PAU:28]I'm going out to our[N]house in the suburbs.[N]If you have problems,[N]come and talk to me.[FIN]From now on Nagisa will[N]be your assistant.[N]Try not to bother her.[N]Do the best you can.[END]`

string_05AD50 `[DFT][TPL:2]Kurogane[PAU:14], let's go.[END]`

string_05AD65 `[DEF][TPL:2][NAM:0]?[N][PAU:14]The one who saved the[N]children? Well done.[FIN]Anyway, [PAU:1E][PAL:2]Flavon[PAL:0] and I[N]are going on a trip.[N]I don't know when[N]we will be back.[FIN]You will have to take care[N]of yourself. I'll leave[N]Kurogane with you.[N]Take care of him.[FIN]Well, [NAM:0],[N][PAU:1E]do your best.[END]`

string_05AE24 `[DEF][TPL:2][PAU:3C][DLY:1]You've come to![N][DLY:0][PAU:3C]Where does it hurt!?[FIN]What?[PAU:1E] Old Rococo?[N][PAU:32]Ha ha ha.[N]You were dreaming![N][PAU:1E]This is your house.[FIN]Do you remember?[N][PAU:28]I installed a switch to[N]blow up the Fortress[N]with a Laser.[FIN]The Fortress exploded...[N][PAU:28]You were lying in the[N]wreckage of the Fortress.[N][PAU:28]I'm glad you're safe.[FIN]What? [PAU:3C][TPL:0]?[N][PAU:1E]I picked it up from the[N]wreckage of the fortress.[N][PAU:1E]We'll talk about it later.[END]`

string_05AF6D `[DEF] [NAM:0] has gotten[N][PAL:2] Stone 1[PAL:0]!`

string_05AF85 `[DEF]Why is your inventory[N]full? I'll keep this.[N][PAU:1E]Rearrange your inventory.[END]`

string_05AFC0 `[DEF][TPL:2]You can get up now.[N]Are you sure you're OK?[N][PAU:1E]Don't push yourself.[END]`

string_05AFF0 `[DEF][TPL:2][NAM:0],[PAU:1E] are you OK?[N][PAU:28]Do whatever you want.[N]Don't push yourself.[END]`

string_05B028 `[DEF][TPL:2]What do you think?[N] I believe it.[N] Kind of suspicious.`

string_05B05D `[CLR]Really?[N][PAU:1E]I don't think they're[N]so bad...[NXT]`

string_05B084 `[CLR]... You too?[N][PAU:1E]I don't think they're[N]so bad...[NXT]`

string_05B0AE `[DEF]Well, [PAU:1E]these 3 [TPL:0] -[N]I've decided to give[N][PAU:1E]them to you.[N]Use them well.[NXT]`

string_05B0E6 `[DEF][TPL:2]It's a father talking,[N]but you [PAU:1E]seem to have[N]grown up quickly.[FIN]Well[PAU:1E], not your height...[N][PAU:3C]The [PAU:1E][TPL:0] are yours.[N]If you want to help them[N]I won't stop you.[END]`

string_05B164 `[DEF][TPL:2]Your inventory's full??[N]Well, rearrange[N]some of it.[END]`

string_05B187 `[DEF] [NAM:0] has gotten[N][PAL:2] Stone 1[PAL:0]![FIN] [NAM:0] has gotten[N][PAL:2] Stone 2[PAL:0]![FIN] [NAM:0] has gotten[N][PAL:2] Stone 3[PAL:0]!`

string_05B1CD `[DEF][TPL:2]I'll give it back to you,[N]if it's something[N]important.[NXT]`

string_05B1FB `[DEF][TPL:2]You haven't straightened[N]up your inventory?[N][PAU:1E]I'll take this![END]`

string_05B231 `[DEF][TPL:2]You're [NAM:0] right?[N]Ha ha. You can't fool me,[N]I see what you're up to![END]`