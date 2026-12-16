---------------------------------------------

actor_0A9A27 [
  actor < #00, #00, #49, #00, #00, {

  code_0A9A2C:
    COP [set_interact] ( &code_0A9A3F )
    COP [solid_on]

  code_0A9A32:
    COP [mark_resume]
    COP [wait_facing] ( &code_0A9A32 )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_0A9A32
} >
]

code_0A9A3F {
    COP [branch_if_companions] ( #$0002, &code_0A9A4A )
    COP [show_dialog] ( &string_0A9A4F )
    RTL 
}

code_0A9A4A {
    COP [show_dialog] ( &string_0A9A7B )
    RTL 
}

string_0A9A4F `[DEF]Hey, can't you see?[N]My mother's really upset,[N]you should leave.[END]`

string_0A9A7B `[DEF]Little mouse,[N]you're lucky that you[N]can run away.[N][PAU:1E]Shoot![END]`