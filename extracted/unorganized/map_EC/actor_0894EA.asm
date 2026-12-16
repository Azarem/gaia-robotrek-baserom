?BANK 08

?INCLUDE 'actor_089B53'
?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0894EA [
  actor < #00, #00, #49, #00, #00, {

  code_0894EF:
    COP [gate_flag_expr] ( #$10E0, #$80EA )
    COP [solid_on]
    COP [set_interact] ( &code_08950C )
    COP [set_focus_bind] ( #$0053, #$00EA )

  code_089501:
    COP [wait_facing] ( &code_089501 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_089501
} >
]

code_08950C {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [set_flag] ( #$81CC )
    COP [branch_if_id_claimed] ( #53, &code_089552 )
    COP [show_dialog] ( &string_089562 )
    COP [claim_id] ( #53, &code_08955D )
    COP [show_dialog] ( &string_0895AD )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_089540
    RTL 

  loc_089540:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [show_dialog] ( &string_0895CB )
    COP [unmask_input] ( #$FFF0 )
    COP [set_resume] ( @code_089501 )
    RTL 
}

code_089552 {
    COP [branch_if_companions] ( #$0002, &actor_089B53.code_089BB5 )
    COP [show_dialog] ( &string_0895CB )
    RTL 
}

code_08955D {
    COP [show_dialog] ( &string_089612 )
    RTL 
}

string_089562 `[DEF]At last the Blimp is done![N]I will give it to you.[N]Use it to help you find[N]your father quickly![NXT]`

string_0895AD `[DEF] [NAM:0] received the[N][PAL:2] Blimp[PAL:0]!`

string_0895CB `[DEF]To call the Blimp[N][PAL:2]equip it[N]and push [E2:4000] Button.[N][PAL:0]Go ahead... Try it out.[END]`

string_089612 `[DEF]But...[N][PAU:1E]You must rearrange your[N]inventory a little.[END]`