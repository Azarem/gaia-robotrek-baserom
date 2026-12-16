---------------------------------------------

actor_05DE09 [
  actor < #00, #00, #49, #00, #00, {

  code_05DE0E:
    COP [gate_flag_expr] ( #$1169, #$0087 )
    COP [gate_flag] ( #$80C0 )
    COP [branch_if_flag] ( #$818D, &code_05DE26 )
    COP [branch_if_flags] ( #$1034, #$0087, &code_05DE39 )
} >
]

code_05DE26 {
    COP [solid_on]
    COP [set_interact] ( &code_05DE4F )

  code_05DE2C:
    COP [mark_resume]
    COP [wait_facing] ( &code_05DE2C )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05DE2C
}

code_05DE39 {
    COP [teleport_xy_facing] ( #13, #14, #00 )
    COP [solid_on]
    COP [set_interact] ( &code_05DE70 )

  code_05DE44:
    COP [wait_facing] ( &code_05DE44 )
    COP [set_anim] ( #00 )
    COP [wait_anim_done]
    BRA code_05DE44
}

code_05DE4F {
    COP [branch_if_companions] ( #$0002, &code_05DE75 )
    COP [branch_if_flag] ( #$80C8, &code_05DE6B )
    COP [branch_if_flag] ( #$8020, &code_05DE66 )
    COP [show_dialog] ( &string_05DE7A )
    RTL 
}

code_05DE66 {
    COP [show_dialog] ( &string_05DEE5 )
    RTL 
}

code_05DE6B {
    COP [show_dialog] ( &string_05DEB3 )
    RTL 
}

code_05DE70 {
    COP [show_dialog] ( &string_05DF0C )
    RTL 
}

code_05DE75 {
    COP [show_dialog] ( &string_05DF38 )
    RTL 
}

string_05DE7A `[DEF][TPL:B]The Mayor is a busy man.[N]If you want to talk[N]to him, keep it short.[END]`

string_05DEB3 `[DEF][TPL:B]Don't be naughty.[N]The Mayor hates dogs,[N]put the dog outside.[END]`

string_05DEE5 `[DEF][TPL:B]You again?[N]Don't bother people when[N]they're trying to work.[END]`

string_05DF0C `[DEF][TPL:B]What have you been doing?[N][PAU:1E]Oh...[N][PAU:1E]That's great, [PAU:1E]kid.[END]`

string_05DF38 `[DEF][TPL:B]Hmmm... A goofy-faced[N]little mouse[END]`