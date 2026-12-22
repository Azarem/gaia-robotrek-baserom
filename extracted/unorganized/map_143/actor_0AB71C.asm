?INCLUDE 'chunk_018000'

---------------------------------------------

actor_0AB71C [
  actor < #00, #00, #49, #00, #00, {

  code_0AB721:
    COP [gate_flag_expr] ( #$1104, #$83D1 )
    COP [set_interact] ( &code_0AB750 )
    COP [solid_on]
    COP [set_flag] ( #$8001 )
} >
]

code_0AB731 {
    COP [wait_facing] ( &code_0AB731 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0AB731
}

code_0AB73C {
    COP [walk_to_y] ( #04, #01, #30 )
    COP [step_begin]
    COP [wait_anim_done]
    COP [step_end]
    BRA code_0AB73C

  loc_0AB749:
    COP [unmask_input] ( #$FFF0 )
    COP [destroy_self]
    RTL 
}

code_0AB750 {
    COP [branch_if_companions] ( #$0002, &code_0AB7C5 )
    COP [branch_if_flag] ( #$81B2, &code_0AB765 )
    COP [show_dialog] ( &string_0AB7CA )
    COP [branch_if_id_claimed] ( #4E, &code_0AB7AE )
}

code_0AB765 {
    COP [claim_id] ( #4E, &code_0AB7A5 )
    COP [show_dialog] ( &string_0AB863 )
    LDA #$FF50
    STA $056E
    COP [play_music] ( #17 )
    COP [delay_frames] ( #$01A4 )
    COP [restore_music] ( #FF )
    COP [mark_resume]
    LDA $0872
    BEQ loc_0AB786
    RTL 

  loc_0AB786:
    COP [show_dialog_now] ( &chunk_018000.string_01D9DB )
    COP [show_dialog] ( &string_0AB8FE )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$83D1 )
    COP [set_flag] ( #$8127 )
    COP [set_resume] ( @code_0AB73C )
    RTL 
}

code_0AB7A5 {
    COP [show_dialog] ( &string_0AB8C3 )
    COP [set_flag] ( #$81B2 )
    RTL 
}

code_0AB7AE {
    COP [show_dialog] ( &string_0AB8FE )
    LDA #$0100
    TRB $06
    COP [mask_input] ( #$FFF0 )
    COP [set_flag] ( #$83D1 )
    COP [set_resume] ( @code_0AB73C )
    RTL 
}

code_0AB7C5 {
    COP [show_dialog] ( &string_0AB955 )
    RTL 
}

string_0AB7CA `[DEF]...[PAU:3C][DLY:1][PAL:2]Rask[PAL:0]!![N]I was looking for you![N][DLY:0][PAU:1E]Hey! Anybody home?[N]It's [PAU:1E][PAL:3]Cookie[PAL:0]![FIN]...[PAU:1E]I can't talk here.[N]OK?[PAU:1E] Out in the[N][PAL:2]Forest of Illusion[PAL:0] I hid[N]our [PAL:2]spaceship[PAL:0].[NXT]`

string_0AB863 `[DEF]Did you lose your glasses?[N]We can't find the ship[N]without them.[N]I'll give you these.[FIN] [NAM:0] received the [N][PAL:2] Chameleon Glasses[PAL:0]!`

string_0AB8C3 `[DEF]What happened to[N]the Glasses?[N]Your Inventory's full.[N]Please straighten it up![END]`

string_0AB8FE `[DEF]I'm going to the ship.[FIN]I'll tell [PAL:2]Gateau[PAL:0].[N]Let's talk about it.[N][PAU:1E]OK?[PAL:2] The Forest of Illusion[PAL:0][PAU:1E][N]is waiting.[END]`

string_0AB955 `[DEF]Oh, a quiet mouse.[END]`