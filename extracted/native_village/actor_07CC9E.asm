?BANK 07

?INCLUDE 'actor_07C6B3'
?INCLUDE 'chunk_048000'

---------------------------------------------

actor_07CC9E [
  actor < #00, #00, #49, #00, #00, {

  code_07CCA3:
    COP [solid_on]
    COP [set_interact] ( &code_07CCFA )
    COP [set_flag] ( #$000B )

  code_07CCAD:
    COP [wait_facing] ( &code_07CCAD )
    COP [set_anim] ( #04 )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$800B, &code_07CCCB )
    COP [branch_if_flag] ( #$8001, &code_07CCC4 )
    BRA code_07CCAD
} >
]

code_07CCC4 {
    COP [set_anim] ( #0C )
    COP [wait_anim_done]
    BRA code_07CCC4
}

code_07CCCB {
    COP [spawn_render_child] ( @chunk_048000.code_04BEF9 )

  loc_07CCD0:
    COP [set_anim] ( #0D )
    COP [wait_anim_done]
    COP [branch_if_flag] ( #$800C, &code_07CCA3 )
    BRA loc_07CCD0

  code_07CCDD:
    LDA #$0001
    STA $0608
    LDA #$01C0
    STA $060A
    LDA #$0140
    STA $060C
    COP [request_map] ( #$00B3, #04, #01, #17, #36 )
    COP [mark_resume]
    RTL 
}

code_07CCFA {
    COP [branch_if_companions] ( #$0002, &actor_07C6B3.code_07C772 )
    COP [branch_if_flag] ( #$8368, &code_07CD40 )
    COP [branch_if_flag] ( #$8098, &code_07CD3B )
    COP [branch_if_flag] ( #$8097, &code_07CD2D )
    COP [branch_if_flag] ( #$8095, &code_07CD28 )
    COP [branch_if_flag] ( #$8084, &code_07CD23 )
    COP [show_dialog] ( &string_07CD63 )
    RTL 
}

code_07CD23 {
    COP [show_dialog] ( &string_07CDAF )
    RTL 
}

code_07CD28 {
    COP [show_dialog] ( &string_07CDF4 )
    RTL 
}

code_07CD2D {
    COP [show_dialog] ( &string_07CE23 )
    COP [mask_input] ( #$FFF0 )
    COP [set_resume] ( @code_07CCDD )
    RTL 
}

code_07CD3B {
    COP [show_dialog] ( &string_07CE72 )
    RTL 
}

code_07CD40 {
    COP [branch_if_flags] ( #$11C0, #$0116, &code_07CD5E )
    COP [branch_if_flags] ( #$10B6, #$03CA, &code_07CD55 )
    COP [show_dialog] ( &string_07CEB5 )
    RTL 
}

code_07CD55 {
    COP [show_dialog] ( &string_07CEE3 )
    COP [set_flag] ( #$80B5 )
    RTL 
}

code_07CD5E {
    COP [show_dialog] ( &string_07CF27 )
    RTL 
}

string_07CD63 `[DEF]This is the Elder, the[N]top man in the village![N]But lately the Shaman[N]has been catching up![END]`

string_07CDAF `[DEF]The sacrifice has come[N]back! The Elder says that[N]you're a messenger[N]from the Deity![END]`

string_07CDF4 `[DEF]You saved the village![N]You are the Messenger![N]The Elder said so![END]`

string_07CE23 `[DEF]We know a secret dance[N]that opens the road to[N]the shrine. Come with us,[N]we'll dance it for you.[END]`

string_07CE72 `[DEF]You found the treasure?[N]I'll test you. If you're[N]his messenger you [N]can get his treasure![END]`

string_07CEB5 `[DEF]You've saved the village![N]Your name will be[N]famous here forever![END]`

string_07CEE3 `[DEF]A guy at the inn [PAL:2][N]saw a strange man[N]running to the bay[PAL:0].[N]A bad man![END]`

string_07CF27 `[DEF]The village has had[N]no rain for a long time.[N]The village is parched.[N]We are all thirsty.[END]`