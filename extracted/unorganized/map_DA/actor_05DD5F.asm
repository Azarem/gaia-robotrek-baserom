?BANK 05

?INCLUDE 'actor_05FBEB'

---------------------------------------------

actor_05DD5F [
  actor < #00, #00, #49, #00, #00, {

  code_05DD64:
    COP [gate_flag] ( #$80BE )
    COP [solid_on]
    COP [set_interact] ( &code_05DD7B )

  code_05DD6E:
    COP [mark_resume]
    COP [wait_facing] ( &code_05DD6E )
    COP [set_anim] ( #01 )
    COP [wait_anim_done]
    BRA code_05DD6E
} >
]

code_05DD7B {
    COP [branch_if_companions] ( #$0002, &actor_05FBEB.code_05FCD2 )
    COP [show_dialog] ( &string_05DD86 )
    RTL 
}

string_05DD86 `[DEF]The Mayor doesn't do any[N]work at all. He's fired[N]every staff member who's[N]said anything about it![FIN]No matter what, his[N]secretary, [PAL:3]Rose[PAL:0], does[N]everything.[N]I'm so ashamed![END]`