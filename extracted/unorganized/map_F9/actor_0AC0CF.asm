?BANK 0A

?INCLUDE 'actor_0AD7CD'

---------------------------------------------

actor_0AC0CF [
  actor < #00, #00, #49, #00, #00, {

  code_0AC0D4:
    COP [gate_flag] ( #$80E5 )
    COP [set_interact] ( &code_0AC0EB )
    COP [solid_on]

  code_0AC0DE:
    COP [mark_resume]
    COP [wait_facing] ( &code_0AC0DE )
    COP [set_anim] ( #05 )
    COP [wait_anim_done]
    BRA code_0AC0DE
} >
]

code_0AC0EB {
    COP [branch_if_companions] ( #$0002, &actor_0AD7CD.code_0AD806 )
    COP [show_dialog] ( &string_0AC0F6 )
    RTL 
}

string_0AC0F6 `[DEF][STR:@string_0AC0FC][END]`

string_0AC0FC `What are you doing here?[N]The [PAL:2]Meeting Room[PAL:0] is in use.[N]I'm guarding it so[N]no one gets in.`