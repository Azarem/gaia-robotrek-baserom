?BANK 05

?INCLUDE 'actor_05BB21'

---------------------------------------------

actor_05BFF9 [
  actor < #00, #00, #49, #00, #00, {

  code_05BFFE:
    COP [gate_flag] ( #$0188 )
    COP [solid_on]
    COP [set_interact] ( &code_05C014 )

  code_05C008:
    COP [wait_facing_anim] ( #00, &code_05C008 )
    COP [set_anim] ( #03 )
    COP [wait_anim_done]
    BRA code_05C008
} >
]

code_05C014 {
    COP [branch_if_companions] ( #$0002, &actor_05BB21.code_05BB6F )
    COP [show_dialog] ( &string_05C01F )
    RTL 
}

string_05C01F `[DEF]I'm glad that her[N]father is allowing her[N]to get married.[END]`